import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/database_service.dart';
import '../utils/constants.dart';

class AuthController extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _username = '';

  bool get isLoggedIn => _isLoggedIn;
  String get username => _username;

  AuthController() {
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(AppConstants.keyIsLoggedIn) ?? false;
    _username = prefs.getString(AppConstants.keyUsername) ?? '';
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    // Validate credentials from database
    final user = await DatabaseService.instance.getUserByCredentials(
      username,
      password,
    );

    if (user != null) {
      _isLoggedIn = true;
      _username = username;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(AppConstants.keyIsLoggedIn, true);
      await prefs.setString(AppConstants.keyUsername, username);

      notifyListeners();
      return true;
    }
    return false;
  }

  Future<bool> register(String username, String password) async {
    // Check if user already exists
    final existingUser = await DatabaseService.instance.getUserByUsername(
      username,
    );

    if (existingUser != null) {
      return false; // User already exists
    }

    // Create new user
    final success = await DatabaseService.instance.createUser(
      username,
      password,
    );
    return success;
  }

  Future<void> logout() async {
    _isLoggedIn = false;
    _username = '';

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(AppConstants.keyIsLoggedIn, false);
    await prefs.remove(AppConstants.keyUsername);

    notifyListeners();
  }
}
