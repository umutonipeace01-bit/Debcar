import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../models/payment_card.dart';
import '../../models/transaction_item.dart';
import '../../providers/wallet_provider.dart';
import '../../widgets/section_title.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wallet = context.watch<WalletProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('My wallet')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.ink,
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [Color(0xFF252525), Color(0xFF101010)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Available balance',
                    style: TextStyle(color: Colors.white70, fontSize: 13)),
                const SizedBox(height: 8),
                Text(
                  '\$${wallet.balance.toStringAsFixed(2)}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 25),
                Row(
                  children: [
                    const Icon(Icons.workspace_premium_rounded,
                        color: AppColors.gold),
                    const Spacer(),
                    const Text('DEB WALLET',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            letterSpacing: 2,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          SectionTitle(
            'Payment cards',
            action: '+ Add card',
            onAction: () => _showAddCardDialog(context),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 157,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: wallet.cards.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) =>
                  _PaymentCardView(card: wallet.cards[index], index: index),
            ),
          ),
          const SizedBox(height: 24),
          const SectionTitle('Recent transactions'),
          const SizedBox(height: 6),
          for (final transaction in wallet.transactions)
            _TransactionRow(transaction: transaction),
          const SizedBox(height: 18),
          const Text(
            'Demo wallet only. No real payment details or security codes are stored.',
            style: TextStyle(color: AppColors.muted, fontSize: 11),
          ),
        ],
      ),
    );
  }

  static Future<void> _showAddCardDialog(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (_) => const _AddCardDialog(),
    );
  }
}

class _PaymentCardView extends StatelessWidget {
  const _PaymentCardView({required this.card, required this.index});

  final PaymentCard card;
  final int index;

  @override
  Widget build(BuildContext context) {
    final background = index.isEven
        ? AppColors.ink
        : const Color(0xFF5C4B27);
    return Container(
      width: 255,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(20),
        gradient: LinearGradient(
          colors: [background, const Color(0xFF28231A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.credit_card_rounded,
                  color: AppColors.gold, size: 24),
              const Spacer(),
              Text(card.label.toUpperCase(),
                  style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1)),
            ],
          ),
          const Spacer(),
          Text('••••  ••••  ••••  ${card.lastFour}',
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  letterSpacing: 1.4,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          Row(
            children: [
              Text('EXPIRES ${card.expiry}',
                  style: const TextStyle(
                      color: Colors.white60,
                      fontSize: 9,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w600)),
              const Spacer(),
              const Text('MOCK',
                  style: TextStyle(
                      color: Colors.white60,
                      fontSize: 9,
                      letterSpacing: 1.2,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ],
      ),
    );
  }
}

class _TransactionRow extends StatelessWidget {
  const _TransactionRow({required this.transaction});

  final TransactionItem transaction;

  @override
  Widget build(BuildContext context) {
    final color = transaction.isCredit ? AppColors.green : AppColors.ink;
    return Container(
      margin: const EdgeInsets.only(bottom: 9),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFF5F3ED),
            child: Icon(
              transaction.isCredit
                  ? Icons.south_west_rounded
                  : Icons.directions_car_filled_rounded,
              size: 18,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.title,
                    style: const TextStyle(
                        fontWeight: FontWeight.w700, fontSize: 13)),
                const SizedBox(height: 3),
                Text(transaction.date,
                    style: const TextStyle(
                        color: AppColors.muted, fontSize: 11)),
              ],
            ),
          ),
          Text(
            '${transaction.isCredit ? '+' : '-'}\$${transaction.amount.toStringAsFixed(2)}',
            style: TextStyle(color: color, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _AddCardDialog extends StatefulWidget {
  const _AddCardDialog();

  @override
  State<_AddCardDialog> createState() => _AddCardDialogState();
}

class _AddCardDialogState extends State<_AddCardDialog> {
  final _label = TextEditingController();

  @override
  void dispose() {
    _label.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add mock card'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Add a display label only. Do not enter real card numbers or security codes.',
            style: TextStyle(fontSize: 13, height: 1.4),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _label,
            decoration: const InputDecoration(
                labelText: 'Card label', hintText: 'e.g. VISA'),
          ),
        ],
      ),
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel')),
        FilledButton(
          onPressed: () {
            context.read<WalletProvider>().addMockCard(_label.text);
            Navigator.pop(context);
          },
          child: const Text('Add'),
        ),
      ],
    );
  }
}
