
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/country.dart';
import '../services/country_service.dart';

class CountryProvider extends ChangeNotifier {
  final CountryService _countryService = CountryService();

  List<Country> _countries = [];
  List<Country> _favorites = [];

  bool _isLoading = true;
  String? _error;

  List<Country> get countries => _countries;
  List<Country> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> loadCountries() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final countries = await _countryService.fetchCountries();

      final prefs = await SharedPreferences.getInstance();
      final savedFavorites = prefs.getStringList('favorites') ?? [];

      _countries = countries;

      _favorites = countries.where((country) {
        final id = country.cca3 ?? country.name;
        return savedFavorites.contains(id);
      }).toList();
    } catch (e) {
      _error = 'Impossible de charger les pays.';
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<void> toggleFavorite(Country country) async {
    final id = country.cca3 ?? country.name;

    final exists = _favorites.any(
      (item) => (item.cca3 ?? item.name) == id,
    );

    if (exists) {
      _favorites.removeWhere(
        (item) => (item.cca3 ?? item.name) == id,
      );
    } else {
      _favorites.add(country);
    }

    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      'favorites',
      _favorites.map((item) => item.cca3 ?? item.name).toList(),
    );

    notifyListeners();
  }

  bool isFavorite(Country country) {
    final id = country.cca3 ?? country.name;

    return _favorites.any(
      (item) => (item.cca3 ?? item.name) == id,
    );
  }
}

