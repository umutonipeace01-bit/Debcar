import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FavoriteProvider extends ChangeNotifier {
  static const _storageKey = 'favorite_car_ids';
  final Set<String> _ids = {};

  Set<String> get ids => Set.unmodifiable(_ids);
  bool isFavorite(String carId) => _ids.contains(carId);

  Future<void> load() async {
    final preferences = await SharedPreferences.getInstance();
    _ids
      ..clear()
      ..addAll(preferences.getStringList(_storageKey) ?? const []);
    notifyListeners();
  }

  Future<void> toggle(String carId) async {
    if (!_ids.add(carId)) _ids.remove(carId);
    notifyListeners();
    final preferences = await SharedPreferences.getInstance();
    final saved = await preferences.setStringList(_storageKey, _ids.toList());
    if (!saved) {
      debugPrint('Could not save favorite cars to local preferences.');
    }
  }
}
