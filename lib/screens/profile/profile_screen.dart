import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../models/car.dart';
import '../../providers/car_provider.dart';
import '../../providers/user_provider.dart';
import '../notifications/notifications_screen.dart';
import '../settings/settings_screen.dart';
import '../wallet/wallet_screen.dart';
import 'widgets/edit_profile_dialog.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserProvider>().user;
    return Scaffold(
      appBar: AppBar(
        title: const Text('My profile'),
        actions: [
          IconButton(
            tooltip: 'Settings',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                  builder: (_) => const SettingsScreen()),
            ),
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 5, 20, 25),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
                color: Colors.white, borderRadius: BorderRadius.circular(22)),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 34,
                  backgroundColor: const Color(0xFFE9E6DE),
                  child: ClipOval(
                    child: Image.asset(
                      user.photoUrl,
                      width: 68,
                      height: 68,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.person_rounded, size: 32),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(user.name,
                          style: const TextStyle(
                              fontSize: 17, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 4),
                      Text(user.email,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.muted)),
                      const SizedBox(height: 3),
                      Text(user.phone,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.muted)),
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Edit profile',
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => EditProfileDialog(user: user),
                  ),
                  icon: const Icon(Icons.edit_outlined),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Common functions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          _ProfileAction(
            icon: Icons.build_rounded,
            title: 'Maintain',
            onTap: () => _message(context, 'Maintenance services'),
          ),
          _ProfileAction(
            icon: Icons.handyman_outlined,
            title: 'Auto parts',
            onTap: () => _message(context, 'Auto parts'),
          ),
          _ProfileAction(
            icon: Icons.school_outlined,
            title: 'Driving skills',
            onTap: () => _message(context, 'Driving skills'),
          ),
          _ProfileAction(
            icon: Icons.account_balance_wallet_outlined,
            title: 'Wallet',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                  builder: (_) => const WalletScreen()),
            ),
          ),
          _ProfileAction(
            icon: Icons.add_circle_outline_rounded,
            title: 'Add my cars',
            onTap: () => showDialog<void>(
              context: context,
              builder: (_) => const _AddCarDialog(),
            ),
          ),
          _ProfileAction(
            icon: Icons.notifications_none_rounded,
            title: 'Notifications',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                  builder: (_) => const NotificationsScreen()),
            ),
          ),
          _ProfileAction(
            icon: Icons.share_outlined,
            title: 'Social media links',
            onTap: () => _message(context, 'Social links coming soon'),
          ),
          _ProfileAction(
            icon: Icons.logout_rounded,
            title: 'Log out',
            color: Colors.redAccent,
            onTap: () => showDialog<void>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                title: const Text('Log out?'),
                content: const Text(
                    'This demo profile is stored only on this device.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(dialogContext);
                      _message(context, 'You are still browsing as a guest.');
                    },
                    child: const Text('Continue'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static void _message(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({
    required this.icon,
    required this.title,
    required this.onTap,
    this.color,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: color ?? AppColors.ink),
        title: Text(title,
            style: TextStyle(
                fontSize: 14,
                color: color,
                fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right_rounded,
            size: 20, color: AppColors.muted),
      ),
    );
  }
}

class _AddCarDialog extends StatefulWidget {
  const _AddCarDialog();

  @override
  State<_AddCarDialog> createState() => _AddCarDialogState();
}

class _AddCarDialogState extends State<_AddCarDialog> {
  final _nameController = TextEditingController();
  final _brandController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('Add a car'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: 'Car name'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _brandController,
            decoration: const InputDecoration(labelText: 'Brand'),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            final name = _nameController.text.trim();
            final brand = _brandController.text.trim();
            if (name.isEmpty || brand.isEmpty) return;
            context.read<CarProvider>().addCar(
                  Car(
                    id: 'user-${DateTime.now().microsecondsSinceEpoch}',
                    name: name,
                    brand: brand,
                    pricePerDay: 125,
                    rating: 4.8,
                    imageUrl: '',
                    description: 'A new car added to your personal collection.',
                    seats: 5,
                    maxSpeed: 200,
                    engineOutput: '200 hp',
                  ),
                );
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Car added to the collection.')),
            );
          },
          child: const Text('Add car'),
        ),
      ],
    );
  }
}
