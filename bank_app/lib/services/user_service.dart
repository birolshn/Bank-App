import 'package:flutter/material.dart';

import '../models/models.dart';

class UserService extends ChangeNotifier {
  User? _currentUser;
  Account? _currentAccount;

  // Demo kullanıcı verileri
  final Map<String, User> _users = {
    'user': User(
      id: '1',
      username: 'user',
      fullName: 'Ahmet Yılmaz',
      email: 'ahmet.yilmaz@example.com',
      balance: 15750.50,
      accountNumber: '1234567890',
      cardNumber: '1234-5678-9012-3456',
    ),
    'demo': User(
      id: '2',
      username: 'demo',
      fullName: 'Fatma Demir',
      email: 'fatma.demir@example.com',
      balance: 8920.25,
      accountNumber: '0987654321',
      cardNumber: '9876-5432-1098-7654',
    ),
  };

  final Map<String, Account> _accounts = {
    '1': Account(
      id: '1',
      userId: '1',
      accountType: 'Vadesiz TL',
      balance: 15750.50,
      cardNumber: '1234-5678-9012-3456',
      // diğer gerekli alanlar...
    ),
    '2': Account(
      id: '2',
      userId: '2',
      accountType: 'Vadesiz TL',
      balance: 8920.25,
      cardNumber: '9876-5432-1098-7654',
      // diğer gerekli alanlar...
    ),
  };

  // Mevcut kullanıcıyı getir
  User? get currentUser => _currentUser;

  void setCurrentUser(User user) {
    _currentUser = user;
    _currentAccount = _accounts[user.id];
    notifyListeners();
    // If you want to notify listeners, extend ChangeNotifier and call notifyListeners();
  }

  // Kullanıcı verilerini yükle
  Future<Map<String, dynamic>?> loadUserData(String username) async {
    // Gerçek uygulamada API çağrısı yapılır
    await Future.delayed(Duration(milliseconds: 500)); // Simüle edilmiş gecikme

    if (_users.containsKey(username)) {
      _currentUser = _users[username];
      // Kullanıcının hesap bilgilerini de yükle
      _currentAccount = _accounts[_currentUser!.id];

      return {'user': _currentUser, 'account': _currentAccount};
    }
    return null;
  }

  // Kullanıcı bilgilerini güncelle
  Future<bool> updateUserInfo({String? fullName, String? cardNumber}) async {
    if (_currentUser == null) return false;

    try {
      // Gerçek uygulamada API çağrısı yapılır
      await Future.delayed(Duration(milliseconds: 300));

      _currentUser = User(
        id: _currentUser!.id,
        username: _currentUser!.username,
        fullName: fullName ?? _currentUser!.fullName,
        cardNumber: cardNumber ?? _currentUser!.cardNumber,
        email: _currentUser!.email,
        balance: _currentUser!.balance,
        accountNumber: _currentUser!.accountNumber,
      );

      // Local storage'da da güncelle
      _users[_currentUser!.username] = _currentUser!;

      return true;
    } catch (e) {
      return false;
    }
  }

  // Bakiye güncelle
  Future<bool> updateBalance(double newBalance) async {
    if (_currentAccount == null) return false;

    try {
      // Gerçek uygulamada API çağrısı yapılır
      await Future.delayed(Duration(milliseconds: 200));

      _currentAccount = _currentAccount!.copyWith(balance: newBalance);

      // Local storage'da da güncelle
      _accounts[_currentUser!.id] = _currentAccount!;

      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  // Para yatır
  Future<bool> deposit(double amount) async {
    if (_currentAccount == null || amount <= 0) return false;

    try {
      final newBalance = _currentAccount!.balance + amount;
      return await updateBalance(newBalance);
    } catch (e) {
      return false;
    }
  }

  // Para çek
  Future<bool> withdraw(double amount) async {
    if (_currentAccount == null ||
        amount <= 0 ||
        amount > _currentAccount!.balance) {
      return false;
    }

    try {
      final newBalance = _currentAccount!.balance - amount;
      return await updateBalance(newBalance);
    } catch (e) {
      return false;
    }
  }

  // Para transferi
  Future<bool> transfer(String toIban, double amount) async {
    if (_currentAccount == null ||
        amount <= 0 ||
        amount > _currentAccount!.balance ||
        toIban.isEmpty) {
      return false;
    }

    try {
      // Gerçek uygulamada alıcı hesabın geçerliliği kontrol edilir
      await Future.delayed(Duration(milliseconds: 800)); // Transfer simülasyonu

      // Kendi bakiyemizi azalt
      final newBalance = _currentAccount!.balance - amount;
      return await updateBalance(newBalance);
    } catch (e) {
      return false;
    }
  }

  // Fatura öde
  Future<bool> payBill(String billNumber, double amount) async {
    if (_currentAccount == null ||
        amount <= 0 ||
        amount > _currentAccount!.balance ||
        billNumber.isEmpty) {
      return false;
    }

    try {
      // Gerçek uygulamada fatura doğrulaması yapılır
      await Future.delayed(Duration(milliseconds: 600)); // Ödeme simülasyonu

      final newBalance = _currentAccount!.balance - amount;
      return await updateBalance(newBalance);
    } catch (e) {
      return false;
    }
  }

  // IBAN doğrula
  Future<bool> validateIban(String iban) async {
    try {
      // Gerçek uygulamada API çağrısı yapılır
      await Future.delayed(Duration(milliseconds: 400));

      // Demo için basit doğrulama
      return iban.length >= 20 && iban.toUpperCase().startsWith('TR');
    } catch (e) {
      return false;
    }
  }

  // IBAN ile kullanıcı bilgilerini getir (transfer için)
  Future<Map<String, String>?> getUserByIban(String iban) async {
    try {
      await Future.delayed(Duration(milliseconds: 300));

      // Demo veriler - gerçek uygulamada API'den gelir
      final demoIbans = {
        'TR11 1111 2222 3333 4444 55': {'name': 'Ali Veli', 'bank': 'BankApp'},
        'TR22 4444 5555 6666 7777 88': {'name': 'Ayşe Kaya', 'bank': 'BankApp'},
        'TR33 7777 8888 9999 0000 11': {'name': 'Mehmet Öz', 'bank': 'BankApp'},
      };

      return demoIbans[iban];
    } catch (e) {
      return null;
    }
  }

  // Kullanıcı çıkışı
  void logout() {
    _currentUser = null;
    _currentAccount = null;
    notifyListeners();
  }

  // Kart bilgilerini getir
  Map<String, String> getCardInfo() {
    if (_currentUser == null || _currentAccount == null) {
      return {
        'cardNumber': '****-****-****-****',
        'cardHolder': 'KULLANICI',
        'accountType': 'Hesap Yok',
        'expiryDate': '**/**',
      };
    }

    return {
      'cardNumber': _currentUser!.cardNumber,
      'cardHolder': _currentUser!.fullName.toUpperCase(),
      'accountType': _currentAccount!.accountType,
      'expiryDate': '12/28',
    };
  }

  // Hesap özeti getir
  Map<String, dynamic> getAccountSummary() {
    if (_currentUser == null || _currentAccount == null) {
      return {
        'balance': 0.0,
        'accountNumber': 'Hesap Yok',
        'accountType': 'Tanımsız',
        'cardNumber': '****-****-****-****',
      };
    }

    return {
      'balance': _currentAccount!.balance,
      'accountNumber': _currentAccount!.cardNumber.replaceAll('-', ''),
      'accountType': _currentAccount!.accountType,
      'cardNumber': _currentUser!.cardNumber,
    };
  }

  // Şifre değiştir
  Future<bool> changePassword(
    String currentPassword,
    String newPassword,
  ) async {
    if (_currentUser == null || newPassword.length < 4) return false;

    try {
      // Gerçek uygulamada şifre doğrulaması ve güncelleme yapılır
      await Future.delayed(Duration(milliseconds: 500));

      // Demo için basit kontrol
      if (currentPassword == '1234') {
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Hesap limitlerini getir
  Map<String, double> getAccountLimits() {
    return {
      'dailyAtmLimit': 1000.0,
      'dailyShoppingLimit': 5000.0,
      'onlineShoppingLimit': 2000.0,
      'monthlyTransferLimit': 50000.0,
    };
  }

  // Hesap limitlerini güncelle
  Future<bool> updateAccountLimits(Map<String, double> newLimits) async {
    if (_currentUser == null) return false;

    try {
      // Gerçek uygulamada API çağrısı yapılır
      await Future.delayed(Duration(milliseconds: 400));

      // Demo için başarılı döndür
      return true;
    } catch (e) {
      return false;
    }
  }

  // Hesap aktivitelerini getir
  Future<List<String>> getAccountActivities() async {
    try {
      await Future.delayed(Duration(milliseconds: 300));

      return [
        'Giriş yapıldı - ${DateTime.now().subtract(Duration(hours: 2)).toString().substring(0, 16)}',
        'Para transferi yapıldı - ${DateTime.now().subtract(Duration(days: 1)).toString().substring(0, 16)}',
        'Fatura ödendi - ${DateTime.now().subtract(Duration(days: 2)).toString().substring(0, 16)}',
        'Para yatırıldı - ${DateTime.now().subtract(Duration(days: 3)).toString().substring(0, 16)}',
      ];
    } catch (e) {
      return [];
    }
  }

  // Transfer isteği oluştur
  TransferRequest createTransferRequest({
    required String toIban,
    required double amount,
    required String description,
  }) {
    return TransferRequest(
      fromAccountId: _currentAccount?.id ?? '',
      toIban: toIban,
      amount: amount,
      description: description,
    );
  }

  // Maskelenmiş kart numarası getir
  String get maskedCardNumber {
    if (_currentUser == null) return '****-****-****-****';

    final cardNumber = _currentUser!.cardNumber.replaceAll('-', '');
    if (cardNumber.length >= 4) {
      return '****-****-****-${cardNumber.substring(cardNumber.length - 4)}';
    }
    return '****-****-****-****';
  }

  // Hesap numarası getir (kart numarasından)
  String get accountNumber {
    if (_currentUser == null) return '';
    return _currentUser!.cardNumber.replaceAll('-', '');
  }
}
