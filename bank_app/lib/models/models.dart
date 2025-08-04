class User {
  final String id;
  final String username;
  final String fullName;
  final String cardNumber;
  final String? email;
  final num balance;
  final String? accountNumber;

  User({
    required this.id,
    required this.username,
    required this.fullName,
    required this.cardNumber,
    required this.email,
    required this.balance,
    required this.accountNumber,
  });

  //get accountNumber => null;

  //num? get balance => null;
}

class Account {
  final String id;
  final String userId;
  final double balance;
  final String cardNumber;
  final String accountType;

  Account({
    required this.id,
    required this.userId,
    required this.balance,
    required this.cardNumber,
    required this.accountType,
  });

  Account copyWith({
    String? id,
    String? userId,
    double? balance,
    String? cardNumber,
    String? accountType,
  }) {
    return Account(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      balance: balance ?? this.balance,
      cardNumber: cardNumber ?? this.cardNumber,
      accountType: accountType ?? this.accountType,
    );
  }
}

enum TransactionStatus { pending, completed, failed }

class Transaction {
  final String id;
  final String accountId;
  final String description;
  final double amount;
  final DateTime date;
  final TransactionType type;
  final String? referenceNumber;
  final TransactionStatus status;

  Transaction({
    required this.id,
    required this.accountId,
    required this.description,
    required this.amount,
    required this.date,
    required this.type,
    required this.referenceNumber,
    required this.status,
  });

  String get formattedDate {
    // Format as 'dd.MM.yyyy' (e.g., 05.06.2024)
    return '${date.day.toString().padLeft(2, '0')}.${date.month.toString().padLeft(2, '0')}.${date.year}';
  }

  String get formattedTime {
    // Format as 'HH:mm' (e.g., 14:05)
    return '${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}';
  }
}

enum TransactionType { income, transfer, withdraw, payment }

class LoginRequest {
  final String username;
  final String password;

  LoginRequest({required this.username, required this.password});
}

class TransferRequest {
  final String fromAccountId;
  final String toIban;
  final double amount;
  final String description;

  TransferRequest({
    required this.fromAccountId,
    required this.toIban,
    required this.amount,
    required this.description,
  });
}
