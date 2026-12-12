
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

  String _search = '';
  String _selectedRegion = 'All';
  String _sortBy = 'Name Ascending';

  List<Country> get countries => _countries;
  List<Country> get favorites => _favorites;
  bool get isLoading => _isLoading;
  String? get error => _error;

  String get search => _search;
  String get selectedRegion => _selectedRegion;
  String get sortBy => _sortBy;

  List<Country> get filteredCountries {
    List<Country> result = _countries.where((country) {
      final matchesSearch =
          country.name.toLowerCase().contains(_search.toLowerCase());

      final matchesRegion = _selectedRegion == 'All' ||
          country.region == _selectedRegion;

      return matchesSearch && matchesRegion;
    }).toList();

    switch (_sortBy) {
  case 'Name Ascending':
    result.sort((a, b) => a.name.compareTo(b.name));
    break;

  case 'Name Descending':
    result.sort((a, b) => b.name.compareTo(a.name));
    break;

  case 'Population Ascending':
    result.sort((a, b) =>
        (a.population ?? 0).compareTo(b.population ?? 0));
    break;

  case 'Population Descending':
    result.sort((a, b) =>
        (b.population ?? 0).compareTo(a.population ?? 0));
    break;
}

    return result;
  }

  void setSearch(String value) {
    _search = value;
    notifyListeners();
  }

  void setRegion(String value) {
    _selectedRegion = value;
    notifyListeners();
  }

  void setSort(String value) {
    _sortBy = value;
    notifyListeners();
  }

  Future<void> loadCountries() async {
    _isLoading = _countries.isEmpty;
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
      _error = e.toString().replaceFirst('Exception: ', '');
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

