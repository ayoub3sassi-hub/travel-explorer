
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
      throw Exception('API key is missing. Please configure your API key.');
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
  'response_fields':
      'names,capitals,region,flag,population,codes,area,currencies',
},
        );

        final response = await http.get(
          uri,
          headers: {
            'Authorization': 'Bearer $apiKey',
          },
        ).timeout(const Duration(seconds: 15));

        if (response.statusCode != 200) {
          switch (response.statusCode) {
            case 401:
              throw Exception('Invalid API key.');
            case 403:
              throw Exception('API access forbidden. Check your API key settings.');
            case 429:
              throw Exception('API quota exceeded. Please try again later.');
            default:
              if (response.statusCode >= 500) {
                throw Exception('The API server is currently unavailable.');
              }
              throw Exception('API error: ${response.statusCode}');
          }
        }

        final decoded = jsonDecode(response.body);
        final data = decoded['data'];

        if (data == null || data['objects'] == null) {
          throw Exception('Invalid API response.');
        }

        final List objects = data['objects'];

        countries.addAll(
          objects.map(
            (item) => Country.fromJson(item),
          ),
        );

        final meta = data['meta'];
        hasMore = meta != null && meta['more'] == true;

        offset += 100;
      }

      if (countries.isEmpty) {
        throw Exception('No countries found.');
      }

      return countries;
    } on TimeoutException {
      throw Exception('Request timed out. Check your connection.');
    } on http.ClientException {
      throw Exception('Network error. Check your Internet connection.');
    } on FormatException {
      throw Exception('Invalid data received from the API.');
    }
  }
}

