// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class SigninState {
  final String email;
  final String password;

  SigninState({
    required this.email,
    required this.password,
  });

  SigninState copyWith({
    String? email,
    String? password,
  }) {
    return SigninState(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'email': email,
      'password': password,
    };
  }

  factory SigninState.fromMap(Map<String, dynamic> map) {
    return SigninState(
      email: map['email'] as String,
      password: map['password'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory SigninState.fromJson(String source) => SigninState.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'SigninState(email: $email, password: $password)';

  @override
  bool operator ==(covariant SigninState other) {
    if (identical(this, other)) return true;
  
    return 
      other.email == email &&
      other.password == password;
  }

  @override
  int get hashCode => email.hashCode ^ password.hashCode;
}
