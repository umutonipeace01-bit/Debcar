import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/app_user.dart';

class UserProvider extends ChangeNotifier {
  static const _nameKey = 'profile_name';
  static const _emailKey = 'profile_email';
  static const _phoneKey = 'profile_phone';
  String _name = 'Alex Morgan';
  String _email = 'alex.morgan@email.com';
  String _phone = '+1 202 555 0148';

  AppUser get user => AppUser(
        name: _name,
        email: _email,
        phone: _phone,
        photoUrl: 'images/profilepc.jpg',
      );

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    _name = preferences.getString(_nameKey) ?? _name;
    _email = preferences.getString(_emailKey) ?? _email;
    _phone = preferences.getString(_phoneKey) ?? _phone;
    notifyListeners();
  }

  Future<void> updateProfile({
    required String name,
    required String email,
    required String phone,
  }) async {
    _name = name.trim().isEmpty ? _name : name.trim();
    _email = email.trim();
    _phone = phone.trim();
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    final savedName = await preferences.setString(_nameKey, _name);
    final savedEmail = await preferences.setString(_emailKey, _email);
    final savedPhone = await preferences.setString(_phoneKey, _phone);
    if (!savedName || !savedEmail || !savedPhone) {
      debugPrint('Could not save all profile details locally.');
    }
  }
}
