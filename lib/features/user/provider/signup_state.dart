// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SignupState {
  final String username;
  final String email;
  final String telephone;
  final String password;
  final String rePassword;

  SignupState({
    required this.username,
    required this.email,
    required this.telephone,
    required this.password,
    required this.rePassword,
  });

  SignupState copyWith({
    String? username,
    String? email,
    String? telephone,
    String? password,
    String? rePassword,
  }) {
    return SignupState(
      username: username ?? this.username,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
      password: password ?? this.password,
      rePassword: rePassword ?? this.rePassword,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'username': username,
      'email': email,
      'telephone': telephone,
      'password': password,
      'rePassword': rePassword,
    };
  }

  factory SignupState.fromMap(Map<String, dynamic> map) {
    return SignupState(
      username: map['username'] as String,
      email: map['email'] as String,
      telephone: map['telephone'] as String,
      password: map['password'] as String,
      rePassword: map['rePassword'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory SignupState.fromJson(String source) =>
      SignupState.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SignupState(username: $username, email: $email, telephone: $telephone, password: $password, rePassword: $rePassword)';
  }

  @override
  bool operator ==(covariant SignupState other) {
    if (identical(this, other)) return true;

    return other.username == username &&
        other.email == email &&
        other.telephone == telephone &&
        other.password == password &&
        other.rePassword == rePassword;
  }

  @override
  int get hashCode {
    return username.hashCode ^
        email.hashCode ^
        telephone.hashCode ^
        password.hashCode ^
        rePassword.hashCode;
  }
}
