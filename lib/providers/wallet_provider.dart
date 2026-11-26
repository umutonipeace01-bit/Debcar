import 'package:flutter/foundation.dart';

import '../models/payment_card.dart';
import '../models/transaction_item.dart';

class WalletProvider extends ChangeNotifier {
  double balance = 2480.50;
  final List<PaymentCard> cards = [
    const PaymentCard(label: 'VISA', lastFour: '4826'),
    const PaymentCard(label: 'Mastercard', lastFour: '2194'),
  ];
  final List<TransactionItem> transactions = const [
    TransactionItem(
      title: 'BMW M4 Coupe',
      date: 'Nov 24, 2026',
      amount: 195,
      isCredit: false,
    ),
    TransactionItem(
      title: 'Wallet top up',
      date: 'Nov 20, 2026',
      amount: 500,
      isCredit: true,
    ),
    TransactionItem(
      title: 'Mazda CX-5',
      date: 'Nov 12, 2026',
      amount: 110,
      isCredit: false,
    ),
  ];

  void addMockCard(String label) {
    cards.add(PaymentCard(
      label: label.trim().isEmpty ? 'VISA' : label.trim(),
      lastFour: '7308',
    ));
    notifyListeners();
  }
}
