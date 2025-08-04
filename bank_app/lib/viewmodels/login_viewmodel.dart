import 'package:bank_app/services/user_service.dart';
import 'package:flutter/material.dart';
import 'package:bank_app/models/models.dart';
import 'package:bank_app/services/auth_service.dart';
import 'package:provider/provider.dart';

class LoginViewModel extends ChangeNotifier {
  final AuthService _authService;

  LoginViewModel(this._authService);

  bool _isLoading = false;
  String? _errorMessage;
  User? _currentUser;

  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  User? get currentUser => _currentUser;

  Future<bool> login(
    String username,
    String password,
    BuildContext context,
  ) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final user = await _authService.login(
        LoginRequest(username: username, password: password),
      );

      if (user != null) {
        _currentUser = user;

        Provider.of<UserService>(context, listen: false).setCurrentUser(user);
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = "Kullanıcı adı veya şifre hatalı!";
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = "Bir hata oluştu. Lütfen tekrar deneyin.";
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> logout() async {
    await _authService.logout();
    _currentUser = null;
    notifyListeners();
  }
}
