
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TripProvider extends ChangeNotifier {
  List<Map<String, dynamic>> _trips = [];

  List<Map<String, dynamic>> get trips => _trips;

  Future<void> loadTrips() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTrips = prefs.getStringList('my_trips') ?? [];

    _trips = savedTrips
        .map((trip) => Map<String, dynamic>.from(jsonDecode(trip)))
        .toList();

    notifyListeners();
  }

  Future<void> addTrip(Map<String, dynamic> trip) async {
    _trips.add(trip);
    await _saveTrips();
    notifyListeners();
  }

  Future<void> deleteTrip(int index) async {
    _trips.removeAt(index);
    await _saveTrips();
    notifyListeners();
  }

  Future<void> _saveTrips() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setStringList(
      'my_trips',
      _trips.map((trip) => jsonEncode(trip)).toList(),
    );
  }
}
