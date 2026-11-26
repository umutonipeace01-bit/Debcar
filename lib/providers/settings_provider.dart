import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  static const _remindersKey = 'appointment_reminders';
  static const _notificationsKey = 'push_notifications';
  static const _locationKey = 'preferred_location';
  bool appointmentReminders = true;
  bool notificationsEnabled = true;
  String preferredLocation = 'New York, USA';

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    appointmentReminders = preferences.getBool(_remindersKey) ?? true;
    notificationsEnabled = preferences.getBool(_notificationsKey) ?? true;
    preferredLocation =
        preferences.getString(_locationKey) ?? preferredLocation;
    notifyListeners();
  }

  Future<void> setAppointmentReminders(bool value) async {
    appointmentReminders = value;
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setBool(_remindersKey, value);
    if (!saved) debugPrint('Could not save appointment reminder preference.');
  }

  Future<void> setNotificationsEnabled(bool value) async {
    notificationsEnabled = value;
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setBool(_notificationsKey, value);
    if (!saved) debugPrint('Could not save notification preference.');
  }

  Future<void> setPreferredLocation(String value) async {
    preferredLocation = value;
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setString(_locationKey, value);
    if (!saved) debugPrint('Could not save preferred location locally.');
  }
}
