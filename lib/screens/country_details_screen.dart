
import 'package:flutter/material.dart';
import '../models/country.dart';
import '../services/weather_service.dart';

class CountryDetailsScreen extends StatefulWidget {
  final Country country;

  const CountryDetailsScreen({
    super.key,
    required this.country,
  });

  @override
  State<CountryDetailsScreen> createState() =>
      _CountryDetailsScreenState();
}

class _CountryDetailsScreenState
    extends State<CountryDetailsScreen> {
  final WeatherService _weatherService = WeatherService();

  late Future<Map<String, dynamic>> _weatherFuture;

  @override
  void initState() {
    super.initState();
    _loadWeather();
  }

  void _loadWeather() {
    final capital = widget.country.capital;

    if (capital != null && capital.isNotEmpty) {
      _weatherFuture =
          _weatherService.getWeatherByCapital(capital);
    } else {
      _weatherFuture = Future.error('Capital unavailable');
    }
  }

  @override
  Widget build(BuildContext context) {
    final country = widget.country;

    return Scaffold(
      appBar: AppBar(
        title: Text(country.name),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (country.flag != null)
              Center(
                child: Image.network(
                  country.flag!,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.contain,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.flag, size: 100);
                  },
                ),
              ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                country.name,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),

            _buildInfo('Official name', country.officialName),
            _buildInfo('Capital', country.capital),
            _buildInfo('Region', country.region),
            _buildInfo(
              'Population',
              country.population?.toString(),
            ),
            _buildInfo('Country code', country.cca3),

            const SizedBox(height: 20),

            const Text(
              'Weather in the capital 🌤️',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            FutureBuilder<Map<String, dynamic>>(
              future: _weatherFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }

                if (snapshot.hasError) {
                  return const Card(
                    child: ListTile(
                      leading: Icon(Icons.cloud_off),
                      title: Text('Weather unavailable'),
                    ),
                  );
                }

                final weather = snapshot.data!;

                return Card(
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.thermostat),
                        title: const Text('Temperature'),
                        trailing: Text(
                          '${weather['temperature_2m']} °C',
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.water_drop),
                        title: const Text('Humidity'),
                        trailing: Text(
                          '${weather['relative_humidity_2m']} %',
                        ),
                      ),
                      ListTile(
                        leading: const Icon(Icons.air),
                        title: const Text('Wind speed'),
                        trailing: Text(
                          '${weather['wind_speed_10m']} km/h',
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfo(String title, String? value) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(value ?? 'Not available'),
        leading: const Icon(Icons.info_outline),
      ),
    );
  }
}

