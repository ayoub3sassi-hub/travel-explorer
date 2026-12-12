
import 'package:flutter/material.dart';
import '../models/country.dart';
import '../services/weather_service.dart';

class ComparisonScreen extends StatefulWidget {
  final Country country1;
  final Country country2;

  const ComparisonScreen({
    super.key,
    required this.country1,
    required this.country2,
  });

  @override
  State<ComparisonScreen> createState() => _ComparisonScreenState();
}

class _ComparisonScreenState extends State<ComparisonScreen> {
  final WeatherService _weatherService = WeatherService();

  late Future<Map<String, dynamic>>? _weather1;
  late Future<Map<String, dynamic>>? _weather2;

  @override
  void initState() {
    super.initState();

    final capital1 = widget.country1.capital;
    final capital2 = widget.country2.capital;

    _weather1 = capital1 != null
        ? _weatherService.getWeatherByCapital(capital1)
        : null;

    _weather2 = capital2 != null
        ? _weatherService.getWeatherByCapital(capital2)
        : null;
  }

  String _formatNumber(num? value) {
    if (value == null) return 'Unknown';

    return value.toStringAsFixed(0).replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (match) => ',',
    );
  }

  Widget _buildComparisonRow(
    String label,
    String value1,
    String value2,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Text(
                value1,
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),
            Expanded(
              child: Text(
                value2,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWeatherCell(
    Future<Map<String, dynamic>>? weatherFuture,
  ) {
    if (weatherFuture == null) {
      return const Text('Unavailable', textAlign: TextAlign.center);
    }

    return FutureBuilder<Map<String, dynamic>>(
      future: weatherFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SizedBox(
            height: 40,
            child: Center(
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const Text('Unavailable', textAlign: TextAlign.center);
        }

        final weather = snapshot.data!;

        final temperature = weather['temperature_2m'];
        final humidity = weather['relative_humidity_2m'];
        final wind = weather['wind_speed_10m'];

        return Column(
          children: [
            Text(
              temperature != null ? '$temperature °C' : 'N/A',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text('Humidity: ${humidity ?? 'N/A'}%'),
            Text('Wind: ${wind ?? 'N/A'} km/h'),
          ],
        );
      },
    );
  }

  Widget _buildWeatherRow() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: _buildWeatherCell(_weather1)),
            const Expanded(
              child: Text(
                'Weather',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.teal,
                ),
              ),
            ),
            Expanded(child: _buildWeatherCell(_weather2)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final country1 = widget.country1;
    final country2 = widget.country2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Compare Countries'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      if (country1.flag != null)
                        Image.network(
                          country1.flag!,
                          height: 75,
                          errorBuilder: (_, _, _) =>
                              const Icon(Icons.flag, size: 50),
                        ),
                      Text(
                        country1.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                const Text(
                  'VS',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.teal,
                  ),
                ),
                Expanded(
                  child: Column(
                    children: [
                      if (country2.flag != null)
                        Image.network(
                          country2.flag!,
                          height: 75,
                          errorBuilder: (_, _, _) =>
                              const Icon(Icons.flag, size: 50),
                        ),
                      Text(
                        country2.name,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            _buildComparisonRow(
              'Capital',
              country1.capital ?? 'Unknown',
              country2.capital ?? 'Unknown',
            ),
            _buildComparisonRow(
              'Region',
              country1.region ?? 'Unknown',
              country2.region ?? 'Unknown',
            ),
            _buildComparisonRow(
              'Population',
              _formatNumber(country1.population),
              _formatNumber(country2.population),
            ),
            _buildComparisonRow(
              'Area (km²)',
              _formatNumber(country1.area),
              _formatNumber(country2.area),
            ),
            _buildComparisonRow(
              'Currency',
              country1.currency ?? 'Unknown',
              country2.currency ?? 'Unknown',
            ),

            _buildWeatherRow(),

            _buildComparisonRow(
              'Official name',
              country1.officialName ?? 'Unknown',
              country2.officialName ?? 'Unknown',
            ),
            _buildComparisonRow(
              'Country code',
              country1.cca3 ?? 'Unknown',
              country2.cca3 ?? 'Unknown',
            ),
          ],
        ),
      ),
    );
  }
}
