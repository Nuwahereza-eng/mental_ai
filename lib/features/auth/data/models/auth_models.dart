import 'user.dart';

class AuthResult {
  final bool success;
  final String? message;
  final String? token;
  final User? user;

  AuthResult({
    required this.success,
    this.message,
    this.token,
    this.user,
  });

  factory AuthResult.success({String? token, User? user}) {
    return AuthResult(
      success: true,
      token: token,
      user: user,
    );
  }

  factory AuthResult.failure(String message) {
    return AuthResult(
      success: false,
      message: message,
    );
  }
}

class LoginRequest {
  final String email;
  final String password;

  LoginRequest({
    required this.email,
    required this.password,
  });

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'password': password,
    };
  }
}

class RegisterRequest {
  final String name;
  final String email;
  final String password;
  final String preferredLanguage;

  RegisterRequest({
    required this.name,
    required this.email,
    required this.password,
    required this.preferredLanguage,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'email': email,
      'password': password,
      'preferredLanguage': preferredLanguage,
    };
  }
}