import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/app_constants.dart';
import '../models/user.dart';
import '../models/auth_models.dart';

class AuthService {
  static const String _baseUrl = AppConstants.baseUrl;
  static const String _tokenKey = AppConstants.userTokenKey;
  static const String _userKey = AppConstants.userDataKey;

  // Simulate API calls for demo purposes
  Future<AuthResult> login(LoginRequest request) async {
    try {
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 2));
      
      // For demo purposes, accept any email/password combination
      // In a real app, this would make an HTTP request to your backend
      if (request.email.isNotEmpty && request.password.length >= 6) {
        final user = User(
          id: '1',
          name: _extractNameFromEmail(request.email),
          email: request.email,
          preferredLanguage: 'en',
          isPremiumUser: false,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        
        const token = 'demo_jwt_token_12345';
        
        // Store token and user data
        await _storeAuthData(token, user);
        
        return AuthResult.success(token: token, user: user);
      } else {
        return AuthResult.failure('Invalid email or password');
      }
    } catch (e) {
      return AuthResult.failure('Login failed: ${e.toString()}');
    }
  }

  Future<AuthResult> register(RegisterRequest request) async {
    try {
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 2));
      
      // For demo purposes, accept any valid registration data
      // In a real app, this would make an HTTP request to your backend
      if (request.email.isNotEmpty && 
          request.password.length >= 8 && 
          request.name.trim().length >= 2) {
        
        final user = User(
          id: DateTime.now().millisecondsSinceEpoch.toString(),
          name: request.name.trim(),
          email: request.email,
          preferredLanguage: request.preferredLanguage,
          isPremiumUser: false,
          createdAt: DateTime.now(),
          updatedAt: DateTime.now(),
        );
        
        const token = 'demo_jwt_token_67890';
        
        // Store token and user data
        await _storeAuthData(token, user);
        
        return AuthResult.success(token: token, user: user);
      } else {
        return AuthResult.failure('Please check your registration details');
      }
    } catch (e) {
      return AuthResult.failure('Registration failed: ${e.toString()}');
    }
  }

  Future<bool> logout() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_tokenKey);
      await prefs.remove(_userKey);
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<String?> getStoredToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_tokenKey);
    } catch (e) {
      return null;
    }
  }

  Future<User?> getStoredUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString(_userKey);
      if (userJson != null) {
        final userMap = jsonDecode(userJson) as Map<String, dynamic>;
        return User.fromJson(userMap);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> isLoggedIn() async {
    final token = await getStoredToken();
    return token != null && token.isNotEmpty;
  }

  Future<AuthResult> refreshToken() async {
    try {
      // In a real app, this would refresh the JWT token
      final currentToken = await getStoredToken();
      if (currentToken != null) {
        return AuthResult.success(token: currentToken);
      } else {
        return AuthResult.failure('No token to refresh');
      }
    } catch (e) {
      return AuthResult.failure('Token refresh failed: ${e.toString()}');
    }
  }

  Future<void> _storeAuthData(String token, User user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_userKey, jsonEncode(user.toJson()));
  }

  String _extractNameFromEmail(String email) {
    return email.split('@').first.split('.').map((part) {
      return part.isNotEmpty 
          ? part[0].toUpperCase() + part.substring(1).toLowerCase()
          : '';
    }).join(' ');
  }

  // Real API implementation would look like this:
  /*
  Future<AuthResult> _loginWithAPI(LoginRequest request) async {
    try {
      final response = await http.post(
        Uri.parse('$_baseUrl/auth/login'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final token = data['token'];
        final user = User.fromJson(data['user']);
        
        await _storeAuthData(token, user);
        
        return AuthResult.success(token: token, user: user);
      } else {
        final error = jsonDecode(response.body)['message'] ?? 'Login failed';
        return AuthResult.failure(error);
      }
    } catch (e) {
      return AuthResult.failure('Network error: ${e.toString()}');
    }
  }
  */
}