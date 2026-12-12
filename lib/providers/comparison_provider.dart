
import 'package:flutter/foundation.dart';
import '../models/country.dart';

class ComparisonProvider extends ChangeNotifier {
  final List<Country> _selectedCountries = [];

  List<Country> get selectedCountries =>
      List.unmodifiable(_selectedCountries);

  bool isSelected(Country country) {
    return _selectedCountries.any(
      (item) => item.cca3 == country.cca3,
    );
  }

  void toggleCountry(Country country) {
    if (isSelected(country)) {
      _selectedCountries.removeWhere(
        (item) => item.cca3 == country.cca3,
      );
    } else {
      if (_selectedCountries.length >= 2) return;
      _selectedCountries.add(country);
    }

    notifyListeners();
  }

  void clearComparison() {
    _selectedCountries.clear();
    notifyListeners();
  }
}
