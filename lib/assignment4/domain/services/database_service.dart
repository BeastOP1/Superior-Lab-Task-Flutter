import 'package:hassan_farooq_siddiqi/assignment4/model/user_model.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();
  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('users.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 2,
      onCreate: _createDB,
      onUpgrade: _upgradeDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users(
        localId INTEGER PRIMARY KEY AUTOINCREMENT,
        firebaseId TEXT,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        createdAt TEXT NOT NULL,
        updatedAt TEXT NOT NULL,
        isSynced INTEGER NOT NULL DEFAULT 1
      )
    ''');

    // Create indexes
    await db.execute('''
      CREATE INDEX idx_firebaseId ON users(firebaseId)
    ''');
    await db.execute('''
      CREATE INDEX idx_email ON users(email)
    ''');
  }

  Future _upgradeDB(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute('ALTER TABLE users ADD COLUMN isSynced INTEGER NOT NULL DEFAULT 1');
    }
  }

  // Insert user
  Future<int> insertUser(UserModel user) async {
    final db = await database;
    return await db.insert('users', user.toMap());
  }

  // Get all users
  Future<List<UserModel>> getAllUsers() async {
    final db = await database;
    final result = await db.query('users', orderBy: 'updatedAt DESC');
    return result.map((map) => UserModel.fromMap(map)).toList();
  }

  // Get user by local ID
  Future<UserModel?> getUserByLocalId(int localId) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'localId = ?',
      whereArgs: [localId],
    );
    if (result.isNotEmpty) {
      return UserModel.fromMap(result.first);
    }
    return null;
  }

  // Get user by Firebase ID
  Future<UserModel?> getUserByFirebaseId(String firebaseId) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'firebaseId = ?',
      whereArgs: [firebaseId],
    );
    if (result.isNotEmpty) {
      return UserModel.fromMap(result.first);
    }
    return null;
  }

  // Update user
  Future<int> updateUser(UserModel user) async {
    final db = await database;
    return await db.update(
      'users',
      user.toMap(),
      where: 'localId = ?',
      whereArgs: [user.localId],
    );
  }

  // Delete user
  Future<int> deleteUser(int localId) async {
    final db = await database;
    return await db.delete(
      'users',
      where: 'localId = ?',
      whereArgs: [localId],
    );
  }

  // Get unsynced users
  Future<List<UserModel>> getUnsyncedUsers() async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'isSynced = ?',
      whereArgs: [0],
    );
    return result.map((map) => UserModel.fromMap(map)).toList();
  }

  // Update sync status
  Future<void> updateSyncStatus(int localId, String firebaseId, bool isSynced) async {
    final db = await database;
    await db.update(
      'users',
      {
        'firebaseId': firebaseId,
        'isSynced': isSynced ? 1 : 0,
        'updatedAt': DateTime.now().toIso8601String(),
      },
      where: 'localId = ?',
      whereArgs: [localId],
    );
  }

  // Delete all users
  Future<void> deleteAllUsers() async {
    final db = await database;
    await db.delete('users');
  }

  // Batch insert for Firebase sync
  Future<void> batchInsertUsers(List<UserModel> users) async {
    final db = await database;
    final batch = db.batch();
    for (var user in users) {
      batch.insert('users', user.toMap());
    }
    await batch.commit(noResult: true);
  }

  Future close() async {
    final db = await database;
    await db.close();
    _database = null;
  }
}