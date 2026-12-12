import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/country.dart';

class CountryService {
  static const String baseUrl =
      'https://api.restcountries.com/countries/v5';

  static const String apiKey =
      String.fromEnvironment('RC_API_KEY');

  Future<List<Country>> fetchCountries() async {
    if (apiKey.isEmpty) {
      throw Exception('Clé API manquante.');
    }

    try {
      List<Country> countries = [];
      int offset = 0;
      bool hasMore = true;

      while (hasMore) {
        final uri = Uri.parse(baseUrl).replace(
          queryParameters: {
            'limit': '100',
            'offset': offset.toString(),
          },
        );

        final response = await http.get(
          uri,
          headers: {
            'Authorization': 'Bearer $apiKey',
          },
        ).timeout(const Duration(seconds: 15));

        if (response.statusCode != 200) {
          throw Exception(
            'Erreur API : ${response.statusCode}',
          );
        }

        final decoded = jsonDecode(response.body);
        final data = decoded['data'];

        final List objects = data['objects'];

        countries.addAll(
          objects.map((item) => Country.fromJson(item)),
        );

        final meta = data['meta'];
        hasMore = meta['more'] == true;

        offset += 100;
      }

      if (countries.isEmpty) {
        throw Exception('Aucun pays trouvé.');
      }

      return countries;
    } on TimeoutException {
      throw Exception('Délai dépassé.');
    } on http.ClientException {
      throw Exception('Erreur de connexion Internet.');
    }
  }
}
