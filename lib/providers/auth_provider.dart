import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;
  String _userName = '';

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;

  Future<void> loadSession() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool('loggedIn') ?? false;
    _userName = prefs.getString('name') ?? '';
    notifyListeners();
  }

  Future<String?> signup(String name, String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', name);
    await prefs.setString('email', email.trim().toLowerCase());
    await prefs.setString('password', password);
    await prefs.setBool('loggedIn', true);
    _userName = name;
    _isLoggedIn = true;
    notifyListeners();
    return null;
  }

  Future<String?> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString('email');
    final savedPassword = prefs.getString('password');

    if (savedEmail == null) {
      return 'No account found. Please sign up first.';
    }
    if (savedEmail != email.trim().toLowerCase() ||
        savedPassword != password) {
      return 'Wrong email or password.';
    }

    _userName = prefs.getString('name') ?? '';
    _isLoggedIn = true;
    await prefs.setBool('loggedIn', true);
    notifyListeners();
    return null;
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('loggedIn', false);
    _isLoggedIn = false;
    notifyListeners();
  }
}