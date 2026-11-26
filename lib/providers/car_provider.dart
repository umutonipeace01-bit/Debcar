import 'package:flutter/foundation.dart';

import '../data/mock_cars.dart';
import '../models/car.dart';

class CarProvider extends ChangeNotifier {
  final List<Car> _cars = List<Car>.of(mockCars);
  String _query = '';
  String? _selectedBrand;

  List<Car> get cars => List.unmodifiable(_cars);
  String get query => _query;
  String? get selectedBrand => _selectedBrand;

  List<Car> get visibleCars {
    return _cars.where((car) {
      final matchesBrand =
          _selectedBrand == null || car.brand == _selectedBrand;
      final matchesQuery = _query.isEmpty ||
          car.name.toLowerCase().contains(_query.toLowerCase()) ||
          car.brand.toLowerCase().contains(_query.toLowerCase());
      return matchesBrand && matchesQuery;
    }).toList();
  }

  void search(String value) {
    _query = value.trim();
    notifyListeners();
  }

  void selectBrand(String? brand) {
    _selectedBrand = _selectedBrand == brand ? null : brand;
    notifyListeners();
  }

  void addCar(Car car) {
    _cars.insert(0, car);
    _selectedBrand = null;
    notifyListeners();
  }
}
