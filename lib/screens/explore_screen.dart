
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/country.dart';
import '../providers/country_provider.dart';
import '../providers/comparison_provider.dart';
import '../widgets/country_card.dart';
import 'comparison_screen.dart';
import 'my_trips_screen.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key});

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  int _selectedIndex = 0;

  final List<String> _regions = [
    'All',
    'Africa',
    'Americas',
    'Asia',
    'Europe',
    'Oceania',
  ];

  void _toggleComparison(
    Country country,
    ComparisonProvider comparison,
  ) {
    if (!comparison.isSelected(country) &&
        comparison.selectedCountries.length >= 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('You can compare only two countries.'),
        ),
      );
      return;
    }

    comparison.toggleCountry(country);
  }

  Widget _buildCountryGrid(
    List<Country> countries,
    CountryProvider provider,
    ComparisonProvider comparison,
  ) {
    if (countries.isEmpty) {
      return const Center(
        child: Text('Aucun pays trouvé.'),
      );
    }

    return RefreshIndicator(
      onRefresh: provider.loadCountries,
      child: GridView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: countries.length,
        gridDelegate:
            const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.85,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemBuilder: (context, index) {
          final country = countries[index];

          return CountryCard(
            country: country,
            isFavorite: provider.isFavorite(country),
            isSelectedForComparison:
                comparison.isSelected(country),
            onFavoritePressed: () {
              provider.toggleFavorite(country);
            },
            onComparePressed: () {
              _toggleComparison(country, comparison);
            },
          );
        },
      ),
    );
  }

  Widget _buildExplorePage(
    CountryProvider provider,
    ComparisonProvider comparison,
  ) {
    final countries = provider.filteredCountries;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            decoration: const InputDecoration(
              labelText: 'Search country',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
            onChanged: provider.setSearch,
          ),
        ),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonFormField<String>(
            initialValue: provider.sortBy,
            decoration: const InputDecoration(
              labelText: 'Sort countries by',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'Name Ascending',
                child: Text('Name (A-Z)'),
              ),
              DropdownMenuItem(
                value: 'Name Descending',
                child: Text('Name (Z-A)'),
              ),
              DropdownMenuItem(
                value: 'Population Ascending',
                child: Text('Population (Low to High)'),
              ),
              DropdownMenuItem(
                value: 'Population Descending',
                child: Text('Population (High to Low)'),
              ),
            ],
            onChanged: (value) {
              if (value != null) {
                provider.setSort(value);
              }
            },
          ),
        ),

        const SizedBox(height: 10),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: DropdownButtonFormField<String>(
            initialValue: provider.selectedRegion,
            decoration: const InputDecoration(
              labelText: 'Filter by region',
              border: OutlineInputBorder(),
            ),
            items: _regions.map((region) {
              return DropdownMenuItem<String>(
                value: region,
                child: Text(region),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                provider.setRegion(value);
              }
            },
          ),
        ),

        const SizedBox(height: 8),

        Expanded(
          child: _buildCountryGrid(
            countries,
            provider,
            comparison,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CountryProvider>();
    final comparison = context.watch<ComparisonProvider>();

    final selectedCount = comparison.selectedCountries.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          _selectedIndex == 0
              ? 'Travel Explorer'
              : _selectedIndex == 1
                  ? 'My Favorites'
                  : 'My Trips',
        ),
        centerTitle: true,
      ),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : provider.error != null
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(provider.error!),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: provider.loadCountries,
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                )
              : _selectedIndex == 0
                  ? _buildExplorePage(provider, comparison)
                  : _selectedIndex == 1
                      ? _buildCountryGrid(
                          provider.favorites,
                          provider,
                          comparison,
                        )
                      : const MyTripsScreen(),

      floatingActionButton: selectedCount == 2
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ComparisonScreen(
                      country1: comparison.selectedCountries[0],
                      country2: comparison.selectedCountries[1],
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.compare_arrows),
              label: const Text('Compare countries'),
            )
          : selectedCount == 1
              ? FloatingActionButton.extended(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Select one more country.'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.compare_arrows),
                  label: const Text('Select one more country'),
                )
              : null,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.flight),
            label: 'My Trips',
          ),
        ],
      ),
    );
  }
}
