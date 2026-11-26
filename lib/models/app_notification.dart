class AppNotification {
  const AppNotification({
    required this.title,
    required this.message,
    required this.date,
    required this.time,
    required this.iconCodePoint,
  });

  final String title;
  final String message;
  final String date;
  final String time;
  final int iconCodePoint;
}
