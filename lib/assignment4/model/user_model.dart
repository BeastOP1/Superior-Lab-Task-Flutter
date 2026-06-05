class UserModel {
  final String? id; // Firestore document ID
  final int? localId; // SQLite auto-increment ID
  final String name;
  final String email;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isSynced; // For sync mechanism

  UserModel({
    this.id,
    this.localId,
    required this.name,
    required this.email,
    DateTime? createdAt,
    DateTime? updatedAt,
    this.isSynced = true,
  }) : createdAt = createdAt ?? DateTime.now(),
       updatedAt = updatedAt ?? DateTime.now();

  // Convert to Map for SQLite
  Map<String, dynamic> toMap() {
    return {
      'localId': localId,
      'firebaseId': id,
      'name': name,
      'email': email,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
      'isSynced': isSynced ? 1 : 0,
    };
  }

  // Create from SQLite Map
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      localId: map['localId'],
      id: map['firebaseId'],
      name: map['name'],
      email: map['email'],
      createdAt: DateTime.parse(map['createdAt']),
      updatedAt: DateTime.parse(map['updatedAt']),
      isSynced: map['isSynced'] == 1,
    );
  }

  // Convert to Map for Firestore
  Map<String, dynamic> toFirestore() {
    return {
      'name': name,
      'email': email,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt.toIso8601String(),
    };
  }

  // Create from Firestore Document
  factory UserModel.fromFirestore(Map<String, dynamic> data, String docId) {
    return UserModel(
      id: docId,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      createdAt: data['createdAt'] != null
          ? DateTime.parse(data['createdAt'])
          : DateTime.now(),
      updatedAt: data['updatedAt'] != null
          ? DateTime.parse(data['updatedAt'])
          : DateTime.now(),
      isSynced: true,
    );
  }

  // Copy with method
  UserModel copyWith({
    String? id,
    int? localId,
    String? name,
    String? email,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isSynced,
  }) {
    return UserModel(
      id: id ?? this.id,
      localId: localId ?? this.localId,
      name: name ?? this.name,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isSynced: isSynced ?? this.isSynced,
    );
  }
}
