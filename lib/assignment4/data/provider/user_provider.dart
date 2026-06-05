// lib/providers/user_provider.dart
import 'package:flutter/material.dart';
import 'package:hassan_farooq_siddiqi/assignment4/domain/services/connectivity_service.dart';
import 'package:hassan_farooq_siddiqi/assignment4/domain/services/firbase_service.dart';
import 'package:hassan_farooq_siddiqi/assignment4/domain/services/sync_service.dart';
import 'package:hassan_farooq_siddiqi/assignment4/model/user_model.dart';
import '../../domain/services/database_service.dart';

class UserProvider extends ChangeNotifier {
  final DatabaseService _databaseService = DatabaseService.instance;
  final FirebaseService _firebaseService = FirebaseService.instance;
  final ConnectivityService _connectivityService = ConnectivityService.instance;
  final SyncService _syncService = SyncService.instance;

  List<UserModel> _users = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<UserModel> get users => _users;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isOnline => _connectivityService.isOnline;

  UserProvider() {
    _connectivityService.onConnectivityChanged = (isOnline) {
      if (isOnline) {
        syncData();
      }
      notifyListeners();
    };
  }

  // Load users based on connectivity
  Future<void> loadUsers() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final isOnline = await _connectivityService.checkConnectivity();

      if (isOnline) {
        // Online: Fetch from Firebase and sync to SQLite
        final firebaseUsers = await _firebaseService.getAllUsers();
        _users = firebaseUsers;

        // Store locally for offline access
        await _databaseService.deleteAllUsers();
        for (var user in firebaseUsers) {
          await _databaseService.insertUser(user);
        }
      } else {
        // Offline: Fetch from SQLite
        _users = await _databaseService.getAllUsers();
      }
    } catch (e) {
      _errorMessage = 'Failed to load users: $e';
      // Fallback to local data on error
      _users = await _databaseService.getAllUsers();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add user
  Future<void> addUser(String name, String email) async {
    try {
      final isOnline = await _connectivityService.checkConnectivity();
      final user = UserModel(
        name: name,
        email: email,
        isSynced: false,
      );

      // Always save locally first
      final localId = await _databaseService.insertUser(user);
      final localUser = user.copyWith(localId: localId);
      _users.insert(0, localUser);
      notifyListeners();

      if (isOnline) {
        // Online: Also save to Firebase
        final firebaseId = await _firebaseService.insertUser(localUser);
        await _databaseService.updateSyncStatus(localId, firebaseId, true);

        // Update in-memory list
        final index = _users.indexWhere((u) => u.localId == localId);
        if (index != -1) {
          _users[index] = _users[index].copyWith(
            id: firebaseId,
            isSynced: true,
          );
          notifyListeners();
        }
      }
    } catch (e) {
      _errorMessage = 'Failed to add user: $e';
      notifyListeners();
    }
  }

  // Update user
  Future<void> updateUser(UserModel user, String newName, String newEmail) async {
    try {
      final isOnline = await _connectivityService.checkConnectivity();
      final updatedUser = user.copyWith(
        name: newName,
        email: newEmail,
        isSynced: false,
        updatedAt: DateTime.now(),
      );

      // Update locally
      await _databaseService.updateUser(updatedUser);

      // Update in-memory list
      final index = _users.indexWhere((u) => u.localId == user.localId);
      if (index != -1) {
        _users[index] = updatedUser;
        notifyListeners();
      }

      if (isOnline && user.id != null) {
        // Online: Also update in Firebase
        await _firebaseService.updateUser(user.id!, updatedUser);
        await _databaseService.updateSyncStatus(
          user.localId!,
          user.id!,
          true,
        );

        // Update in-memory list
        if (index != -1) {
          _users[index] = _users[index].copyWith(isSynced: true);
          notifyListeners();
        }
      }
    } catch (e) {
      _errorMessage = 'Failed to update user: $e';
      notifyListeners();
    }
  }

  // Delete user
  Future<void> deleteUser(UserModel user) async {
    try {
      final isOnline = await _connectivityService.checkConnectivity();

      // Delete locally
      await _databaseService.deleteUser(user.localId!);
      _users.removeWhere((u) => u.localId == user.localId);
      notifyListeners();

      if (isOnline && user.id != null) {
        // Online: Also delete from Firebase
        await _firebaseService.deleteUser(user.id!);
      }
    } catch (e) {
      _errorMessage = 'Failed to delete user: $e';
      notifyListeners();
    }
  }

  // Sync data
  Future<void> syncData() async {
    try {
      await _syncService.fullSync();
      await loadUsers(); // Reload after sync
    } catch (e) {
      _errorMessage = 'Sync failed: $e';
      notifyListeners();
    }
  }

  // Clear error
  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}