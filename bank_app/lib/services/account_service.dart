import 'package:bank_app/models/models.dart';

class AccountService {
  // Simüle edilmiş account service
  Future<Account> getAccountByUserId(String userId) async {
    await Future.delayed(Duration(seconds: 1));

    return Account(
      id: "acc1",
      userId: userId,
      balance: 15420.50,
      cardNumber: "•••• •••• •••• 1234",
      accountType: "Vadesiz Hesap",
    );
  }

  Future<Account> updateBalance(String accountId, double newBalance) async {
    await Future.delayed(Duration(seconds: 1));

    return Account(
      id: accountId,
      userId: "user1",
      balance: newBalance,
      cardNumber: "•••• •••• •••• 1234",
      accountType: "Vadesiz Hesap",
    );
  }
}
