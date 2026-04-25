import 'package:flutter/foundation.dart';

class AuthProvider extends ChangeNotifier {
  bool _isLoggedIn = false;

  bool get isLoggedIn => _isLoggedIn;

  // Dummy login: username=admin, password=admin
  bool login({required String username, required String password}) {
    final ok = username.trim() == 'admin' && password.trim() == 'admin';
    _isLoggedIn = ok;
    notifyListeners();
    return ok;
  }

  void logout() {
    _isLoggedIn = false;
    notifyListeners();
  }
}
