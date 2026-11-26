import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../providers/settings_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.watch<SettingsProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const _GroupLabel('PREFERENCES'),
          Card(
            child: SwitchListTile(
              value: settings.appointmentReminders,
              onChanged: context
                  .read<SettingsProvider>()
                  .setAppointmentReminders,
              title: const Text('Appointment reminders',
                  style: TextStyle(fontSize: 14)),
              secondary: const Icon(Icons.event_available_outlined),
              activeTrackColor: AppColors.gold,
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.location_on_outlined),
              title: const Text('Preferred location',
                  style: TextStyle(fontSize: 14)),
              subtitle: Text(settings.preferredLocation,
                  style: const TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showLocationDialog(context, settings),
            ),
          ),
          Card(
            child: SwitchListTile(
              value: settings.notificationsEnabled,
              onChanged:
                  context.read<SettingsProvider>().setNotificationsEnabled,
              title: const Text('Notification preferences',
                  style: TextStyle(fontSize: 14)),
              secondary: const Icon(Icons.notifications_active_outlined),
              activeTrackColor: AppColors.gold,
            ),
          ),
          const SizedBox(height: 20),
          const _GroupLabel('HELP & INFORMATION'),
          Card(
            child: ExpansionTile(
              leading: const Icon(Icons.help_outline_rounded),
              title: const Text('FAQs', style: TextStyle(fontSize: 14)),
              children: const [
                _Faq(
                  question: 'How do I book a car?',
                  answer:
                      'Choose a car, review its details, then use the booking action to begin a reservation.',
                ),
                _Faq(
                  question: 'Can I change my booking?',
                  answer:
                      'Contact support with your booking details to discuss available changes.',
                ),
                _Faq(
                  question: 'Are wallet payments real?',
                  answer:
                      'No. The wallet in this demo uses sample transactions only.',
                ),
              ],
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.support_agent_rounded),
              title: const Text('Contact support',
                  style: TextStyle(fontSize: 14)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showInfo(
                context,
                'Contact support',
                'Our support team is available at support@debcars.example.',
              ),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.star_outline_rounded),
              title: const Text('Ratings and reviews',
                  style: TextStyle(fontSize: 14)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showInfo(context, 'Thank you!',
                  'Ratings will be available when Deb Cars launches.'),
            ),
          ),
          Card(
            child: ListTile(
              leading: const Icon(Icons.card_giftcard_rounded),
              title:
                  const Text('Incentives', style: TextStyle(fontSize: 14)),
              subtitle: const Text('See offers for your next drive',
                  style: TextStyle(fontSize: 12)),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showInfo(context, 'Your incentives',
                  'A 15% weekend booking offer is ready for you.'),
            ),
          ),
        ],
      ),
    );
  }

  static Future<void> _showLocationDialog(
      BuildContext context, SettingsProvider settings) async {
    final controller = TextEditingController(text: settings.preferredLocation);
    await showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Preferred location'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'City or area'),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancel')),
          FilledButton(
            onPressed: () {
              final location = controller.text.trim();
              if (location.isNotEmpty) settings.setPreferredLocation(location);
              Navigator.pop(dialogContext);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
  }

  static void _showInfo(BuildContext context, String title, String message) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Close')),
        ],
      ),
    );
  }
}

class _GroupLabel extends StatelessWidget {
  const _GroupLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 5, 4, 7),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 10,
          letterSpacing: 1.4,
          color: AppColors.muted,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Faq extends StatelessWidget {
  const _Faq({required this.question, required this.answer});

  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(question,
          style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 5),
        child: Text(answer,
            style: const TextStyle(fontSize: 12, height: 1.4)),
      ),
    );
  }
}
