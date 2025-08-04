import 'package:flutter/material.dart';
import 'package:bank_app/models/models.dart';
import 'package:bank_app/services/account_service.dart';
import 'package:bank_app/services/transaction_service.dart';
//import 'package:bank_app/views/transaction_history_view.dart';

class DashboardViewModel extends ChangeNotifier {
  final AccountService _accountService;
  final TransactionService _transactionService;
  final User user;

  bool _isDisposed = false;

  DashboardViewModel(
    this._accountService,
    this._transactionService,
    this.user,
  ) {
    _loadDashboardData();
  }

  void dispose() {
    _isDisposed = true; // <-- SET FLAG TO TRUE
    super.dispose();
  }

  bool _isLoading = false;
  Account? _account;
  List<Transaction> _transactions = [];
  String? _errorMessage;

  bool get isLoading => _isLoading;
  Account? get account => _account;
  List<Transaction> get transactions => _transactions;
  String? get errorMessage => _errorMessage;

  Future<void> _loadDashboardData() async {
    _isLoading = true;
    notifyListeners();

    try {
      // Paralel olarak account ve transaction verilerini yükle
      final results = await Future.wait([
        _accountService.getAccountByUserId(user.id),
        _transactionService.getTransactionsByAccountId("acc1"),
      ]);

      if (_isDisposed) return;

      _account = results[0] as Account;
      _transactions = results[1] as List<Transaction>;
      _errorMessage = null;
    } catch (e) {
      if (_isDisposed) return;
      _errorMessage = "Veriler yüklenirken hata oluştu.";
    }

    if (_isDisposed) return;
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> transfer(String toIban, double amount) async {
    if (_account == null) return false;

    try {
      final success = await _transactionService.transfer(
        TransferRequest(
          fromAccountId: _account!.id,
          toIban: toIban,
          amount: amount,
          description: "Para Transferi",
        ),
      );

      if (_isDisposed) return false;

      if (success) {
        // Bakiyeyi güncelle
        _account = await _accountService.updateBalance(
          _account!.id,
          _account!.balance - amount,
        );

        // Yeni transaction ekle
        _transactions.insert(
          0,
          Transaction(
            id: "t_${DateTime.now().millisecondsSinceEpoch}",
            accountId: _account!.id,
            description: "Para Transferi - $toIban",
            amount: -amount,
            date: DateTime.now(),
            type: TransactionType.transfer,
            referenceNumber: "ref_${DateTime.now().millisecondsSinceEpoch}",
            status: TransactionStatus.completed,
          ),
        );
        if (_isDisposed) return false;
        notifyListeners();
        return true;
      }
    } catch (e) {
      if (_isDisposed) return false;
      _errorMessage = "Transfer işlemi başarısız.";
      notifyListeners();
    }
    return false;
  }

  Future<bool> deposit(double amount) async {
    if (_account == null) return false;

    try {
      final success = await _transactionService.deposit(_account!.id, amount);
      if (_isDisposed) return false;

      if (success) {
        // Bakiyeyi güncelle
        _account = await _accountService.updateBalance(
          _account!.id,
          _account!.balance + amount,
        );

        // Yeni transaction ekle
        _transactions.insert(
          0,
          Transaction(
            id: "t_${DateTime.now().millisecondsSinceEpoch}",
            accountId: _account!.id,
            description: "Para Yatırma",
            amount: amount,
            date: DateTime.now(),
            type: TransactionType.income,
            referenceNumber: "ref_${DateTime.now().millisecondsSinceEpoch}",
            status: TransactionStatus.completed,
          ),
        );

        notifyListeners();
        return true;
      }
    } catch (e) {
      if (_isDisposed) return false;
      _errorMessage = "Para yatırma işlemi başarısız.";
      notifyListeners();
    }
    return false;
  }

  Future<bool> payBill(
    String billType,
    String billNumber,
    double amount,
  ) async {
    if (_account == null) return false;

    try {
      final success = await _transactionService.payBill(
        _account!.id,
        billType,
        billNumber,
        amount,
      );
      if (_isDisposed) return false;

      if (success) {
        // Bakiyeyi güncelle
        _account = await _accountService.updateBalance(
          _account!.id,
          _account!.balance - amount,
        );

        // Yeni transaction ekle
        _transactions.insert(
          0,
          Transaction(
            id: "t_${DateTime.now().millisecondsSinceEpoch}",
            accountId: _account!.id,
            description: "$billType Faturası",
            amount: -amount,
            date: DateTime.now(),
            type: TransactionType.payment,
            referenceNumber: "ref_${DateTime.now().millisecondsSinceEpoch}",
            status: TransactionStatus.completed,
          ),
        );

        notifyListeners();
        return true;
      }
    } catch (e) {
      if (_isDisposed) return false;
      _errorMessage = "Fatura ödemesi başarısız.";
      notifyListeners();
    }
    return false;
  }

  void refresh() {
    _loadDashboardData();
  }
}
