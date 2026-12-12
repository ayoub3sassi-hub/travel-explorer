
import 'package:flutter/material.dart';
import '../models/country.dart';

class ComparisonScreen extends StatelessWidget {
  final Country country1;
  final Country country2;

  const ComparisonScreen({
    super.key,
    required this.country1,
    required this.country2,
  });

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

  @override
  Widget build(BuildContext context) {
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
                          errorBuilder: (_, __, ___) =>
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
                          errorBuilder: (_, __, ___) =>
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
              country1.area == null
                  ? 'Unknown'
                  : _formatNumber(country1.area),
              country2.area == null
                  ? 'Unknown'
                  : _formatNumber(country2.area),
            ),

            _buildComparisonRow(
              'Currency',
              country1.currency ?? 'Unknown',
              country2.currency ?? 'Unknown',
            ),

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

