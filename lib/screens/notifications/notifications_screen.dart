import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../data/mock_notifications.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        itemCount: mockNotifications.length,
        separatorBuilder: (_, __) => const SizedBox(height: 11),
        itemBuilder: (context, index) {
          final item = mockNotifications[index];
          return Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFFFFF6D7),
                  child: Icon(
                    IconData(item.iconCodePoint, fontFamily: 'MaterialIcons'),
                    color: AppColors.ink,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item.title,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 5),
                      Text(item.message,
                          style: const TextStyle(
                              fontSize: 12,
                              height: 1.45,
                              color: AppColors.muted)),
                      const SizedBox(height: 10),
                      Text('${item.date}  •  ${item.time}',
                          style: const TextStyle(
                              fontSize: 10, color: AppColors.muted)),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
