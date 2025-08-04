import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';
import '../core/constants/app_constants.dart';

class AuthProvider extends ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _error;

  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _currentUser != null;
  String? get error => _error;

  AuthProvider() {
    _loadCurrentUser();
  }

  Future<void> _loadCurrentUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = prefs.getString('current_user_id');
      
      if (userId != null) {
        final userBox = Hive.box<User>('users');
        _currentUser = userBox.get(userId);
        notifyListeners();
      }
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      notifyListeners();
    }
  }

  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final userBox = Hive.box<User>('users');
      
      // Find user by email
      final user = userBox.values.firstWhere(
        (user) => user.email.toLowerCase() == email.toLowerCase(),
        orElse: () => throw Exception('User not found'),
      );

      // In a real app, you would hash the password and compare
      // For demo purposes, we'll use a simple check
      if (password.length < 6) {
        throw Exception('Invalid credentials');
      }

      _currentUser = user;
      
      // Save user session
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user_id', user.id);
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> register(String name, String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call delay
      await Future.delayed(const Duration(seconds: 1));

      final userBox = Hive.box<User>('users');
      
      // Check if user already exists
      final existingUser = userBox.values.any(
        (user) => user.email.toLowerCase() == email.toLowerCase(),
      );

      if (existingUser) {
        throw Exception('User already exists');
      }

      // Create new user
      final newUser = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        name: name,
        createdAt: DateTime.now(),
        preferences: {
          'theme': 'light',
          'notifications': true,
        },
      );

      await userBox.put(newUser.id, newUser);
      
      _currentUser = newUser;
      
      // Save user session
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user_id', newUser.id);
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    try {
      _currentUser = null;
      
      // Clear user session
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('current_user_id');
      
      notifyListeners();
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      notifyListeners();
    }
  }

  Future<void> updateProfile(String name, String? profilePicture) async {
    if (_currentUser == null) return;

    try {
      final updatedUser = _currentUser!.copyWith(
        name: name,
        profilePicture: profilePicture,
      );

      final userBox = Hive.box<User>('users');
      await userBox.put(updatedUser.id, updatedUser);
      
      _currentUser = updatedUser;
      notifyListeners();
    } catch (e) {
      _error = AppConstants.somethingWentWrong;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
} 