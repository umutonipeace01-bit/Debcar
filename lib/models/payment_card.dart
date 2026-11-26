class PaymentCard {
  const PaymentCard({
    required this.label,
    required this.lastFour,
    this.expiry = '12/28',
  });

  final String label;
  final String lastFour;
  final String expiry;
}
