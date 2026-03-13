// notifiers/auth_notifier.dart

import 'package:flutter/foundation.dart';

class AuthNotifier extends ChangeNotifier {
  bool _isLoggedIn = false;
  bool _isAdmin = false;
  String _userName = '';
  String _userEmail = '';

  bool get isLoggedIn => _isLoggedIn;

  bool get isAdmin => _isAdmin;

  String get userName => _userName;

  String get userEmail => _userEmail;

  Future<void> login({
    required String email,
    required String password,
  }) async {
    // Simulate network call
    await Future.delayed(const Duration(seconds: 1));
    _isLoggedIn = true;
    _userName = 'John Doe';
    _userEmail = email;
    _isAdmin = email.contains('admin');
    notifyListeners();
  }

  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 300));
    _isLoggedIn = false;
    _isAdmin = false;
    _userName = '';
    _userEmail = '';
    notifyListeners();
  }

  void toggleAdmin() {
    _isAdmin = !_isAdmin;
    notifyListeners();
  }
}
