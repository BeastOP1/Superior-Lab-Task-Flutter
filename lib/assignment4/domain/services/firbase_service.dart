import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:hassan_farooq_siddiqi/assignment4/model/user_model.dart';

class FirebaseService {
  static final FirebaseService instance = FirebaseService._init();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final String _collection = 'users';

  FirebaseService._init();

  // Insert user to Firestore
  Future<String> insertUser(UserModel user) async {
    try {
      final docRef = await _firestore.collection(_collection).add(user.toFirestore());
      return docRef.id;
    } catch (e) {
      throw Exception('Failed to insert user: $e');
    }
  }

  // Get all users from Firestore
  Future<List<UserModel>> getAllUsers() async {
    try {
      final querySnapshot = await _firestore
          .collection(_collection)
          .orderBy('updatedAt', descending: true)
          .get();

      return querySnapshot.docs
          .map((doc) => UserModel.fromFirestore(doc.data(), doc.id))
          .toList();
    } catch (e) {
      throw Exception('Failed to fetch users: $e');
    }
  }

  // Get user by ID
  Future<UserModel?> getUserById(String docId) async {
    try {
      final docSnapshot = await _firestore.collection(_collection).doc(docId).get();
      if (docSnapshot.exists) {
        return UserModel.fromFirestore(docSnapshot.data()!, docSnapshot.id);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to fetch user: $e');
    }
  }

  // Update user
  Future<void> updateUser(String docId, UserModel user) async {
    try {
      await _firestore.collection(_collection).doc(docId).update(
        user.toFirestore(),
      );
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  // Delete user
  Future<void> deleteUser(String docId) async {
    try {
      await _firestore.collection(_collection).doc(docId).delete();
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }

  // Listen to real-time updates
  Stream<List<UserModel>> listenToUsers() {
    return _firestore
        .collection(_collection)
        .orderBy('updatedAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => UserModel.fromFirestore(doc.data(), doc.id))
        .toList());
  }
}