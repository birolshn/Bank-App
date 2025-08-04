import 'package:bank_app/models/models.dart';
import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  User? _currentUser;

  bool get isAuthenticated => _currentUser != null;
  // Simüle edilmiş authentication service
  Future<User?> login(LoginRequest request) async {
    await Future.delayed(Duration(seconds: 2)); // Simulate API call

    if (request.username == "user" && request.password == "1234") {
      _currentUser = User(
        id: "user1",
        username: "user",
        fullName: "Ahmet Yılmaz",
        cardNumber: "1234",
        email: "ahmet@gmail.com",
        accountNumber: "123456789",
        balance: 1000.00,
      );
      notifyListeners();
      return _currentUser;
    }
    return null;
  }

  Future<void> logout() async {
    await Future.delayed(Duration(milliseconds: 500));
    _currentUser = null;
    // Çıkış yapıldığını BİLDİR!
    notifyListeners();
  }
}
