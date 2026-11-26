import '../models/app_notification.dart';

const mockNotifications = <AppNotification>[
  AppNotification(
    title: 'Booking confirmed',
    message: 'Your BMW M4 reservation is confirmed for tomorrow.',
    date: 'Today',
    time: '09:42 AM',
    iconCodePoint: 0xe876,
  ),
  AppNotification(
    title: 'Special offer for you',
    message: 'Enjoy 15% off your next weekend drive.',
    date: 'Yesterday',
    time: '04:18 PM',
    iconCodePoint: 0xe8f6,
  ),
  AppNotification(
    title: 'Payment received',
    message: 'Your wallet has been updated successfully.',
    date: 'Nov 22, 2026',
    time: '11:06 AM',
    iconCodePoint: 0xe8a1,
  ),
  AppNotification(
    title: 'Time for a check-up',
    message: 'Keep your car in top shape with a quick service check.',
    date: 'Nov 18, 2026',
    time: '08:30 AM',
    iconCodePoint: 0xe869,
  ),
];
