import 'database_service.dart';
import 'firbase_service.dart';

class SyncService {
  static final SyncService instance = SyncService._init();
  final DatabaseService _databaseService = DatabaseService.instance;
  final FirebaseService _firebaseService = FirebaseService.instance;

  SyncService._init();

  // Sync local data to Firebase
  Future<void> syncToFirebase() async {
    try {
      final unsyncedUsers = await _databaseService.getUnsyncedUsers();

      for (var user in unsyncedUsers) {
        if (user.id == null) {
          // New user - insert to Firebase
          final firebaseId = await _firebaseService.insertUser(user);
          await _databaseService.updateSyncStatus(
            user.localId!,
            firebaseId,
            true,
          );
        } else {
          // Existing user - update in Firebase
          await _firebaseService.updateUser(user.id!, user);
          await _databaseService.updateSyncStatus(
            user.localId!,
            user.id!,
            true,
          );
        }
      }
    } catch (e) {
      print('Sync to Firebase failed: $e');
    }
  }

  // Fetch from Firebase and store locally
  Future<void> syncFromFirebase() async {
    try {
      final firebaseUsers = await _firebaseService.getAllUsers();

      for (var firebaseUser in firebaseUsers) {
        final localUser = await _databaseService.getUserByFirebaseId(firebaseUser.id!);

        if (localUser == null) {
          // New user from Firebase - insert locally
          await _databaseService.insertUser(firebaseUser);
        } else {
          // Update local user with Firebase data
          final updatedUser = firebaseUser.copyWith(
            localId: localUser.localId,
            isSynced: true,
          );
          await _databaseService.updateUser(updatedUser);
        }
      }
    } catch (e) {
      print('Sync from Firebase failed: $e');
    }
  }

  // Full sync
  Future<void> fullSync() async {
    await syncToFirebase(); // Push local changes first
    await syncFromFirebase(); // Then pull remote changes
  }
}