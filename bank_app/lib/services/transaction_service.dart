import 'package:bank_app/models/models.dart';

class TransactionService {
  // Simüle edilmiş transaction service
  Future<List<Transaction>> getTransactionsByAccountId(String accountId) async {
    await Future.delayed(Duration(seconds: 1));

    return [
      Transaction(
        id: "t1",
        accountId: accountId,
        description: "Market Alışverişi",
        amount: -250.00,
        date: DateTime.now().subtract(Duration(days: 1)),
        type: TransactionType.payment,
        referenceNumber: "ref12345",
        status: TransactionStatus.completed,
      ),
      Transaction(
        id: "t2",
        accountId: accountId,
        description: "Maaş Ödemesi",
        amount: 5000.00,
        date: DateTime.now().subtract(Duration(days: 2)),
        type: TransactionType.income,
        referenceNumber: "ref67890",
        status: TransactionStatus.completed,
      ),
      Transaction(
        id: "t3",
        accountId: accountId,
        description: "Elektrik Faturası",
        amount: -180.75,
        date: DateTime.now().subtract(Duration(days: 3)),
        type: TransactionType.payment,
        referenceNumber: "ref54321",
        status: TransactionStatus.pending,
      ),
      Transaction(
        id: "t4",
        accountId: accountId,
        description: "ATM Para Çekme",
        amount: -500.00,
        date: DateTime.now().subtract(Duration(days: 4)),
        type: TransactionType.withdraw,
        referenceNumber: "ref98765",
        status: TransactionStatus.completed,
      ),
    ];
  }

  Future<bool> transfer(TransferRequest request) async {
    await Future.delayed(Duration(seconds: 2));
    return true; // Simüle edilmiş başarılı transfer
  }

  Future<bool> deposit(String accountId, double amount) async {
    await Future.delayed(Duration(seconds: 1));
    return true;
  }

  Future<bool> payBill(
    String accountId,
    String billType,
    String billNumber,
    double amount,
  ) async {
    await Future.delayed(Duration(seconds: 2));
    return true;
  }
}
