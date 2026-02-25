// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class UserModel {
  final String id;
  final String username;
  final String email;
  final String telephone;
  final String profilePic;
  final String role;

  UserModel({
    required this.id,
    required this.username,
    required this.email,
    required this.telephone,
    required this.profilePic,
    required this.role,
  });

  UserModel copyWith({
    String? id,
    String? username,
    String? email,
    String? telephone,
    String? profilePic,
    String? role,
  }) {
    return UserModel(
      id: id ?? this.id,
      username: username ?? this.username,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      profilePic: profilePic ?? this.profilePic,
      role: role ?? this.role,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'username': username,
      'email': email,
      'telephone': telephone,
      'profilePic': profilePic,
      'role': role,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'] as String,
      username: map['username'] as String,
      email: map['email'] as String,
      telephone: map['telephone'] as String,
      profilePic: map['profilePic'] as String,
      role: map['role'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserModel(id: $id, username: $username, email: $email, telephone: $telephone, profilePic: $profilePic, role: $role)';
  }

  @override
  bool operator ==(covariant UserModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.username == username &&
        other.email == email &&
        other.telephone == telephone &&
        other.profilePic == profilePic &&
        other.role == role;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        username.hashCode ^
        email.hashCode ^
        telephone.hashCode ^
        profilePic.hashCode ^
        role.hashCode;
  }
}
