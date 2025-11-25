/// The UsersModel class defines properties for user data including id, email, username, and creation
/// date.
/// This class is named UsersModel and likely represents a model for user data in a Dart application.
class UsersModel {
  final String id;
  final String email;
  final String username;
  final String createdAt;

  UsersModel({
    required this.id,
    required this.email,
    required this.username,
    required this.createdAt,
  });

  UsersModel copyWith({
    String? id,
    String? email,
    String? username,
    String? createdAt,
  }) {
    return UsersModel(
      id: id ?? this.id,
      email: email ?? this.email,
      username: username ?? this.username,
      createdAt: createdAt ?? this.createdAt,
    );
  }
  // Convert a UsersModel instance to a Map for serialization.
  Map<String, dynamic> toMap() {
    final result = <String, dynamic>{};
    result.addAll({'id': id});
    result.addAll({'email': email});
    result.addAll({'username': username});
    result.addAll({'createdAt': createdAt});
    return result;
  }
  // Create a UsersModel instance from a Map for deserialization.
  factory UsersModel.fromMap(Map<String, dynamic> map) {
    return UsersModel(
      id: map['id'] ?? '',
      email: map['email'] ?? '',
      username: map['username'] ?? '',
      createdAt: map['createdAt'] ?? '',
    );
  }

}

