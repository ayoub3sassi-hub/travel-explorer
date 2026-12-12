
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/explore_screen.dart';
import 'providers/country_provider.dart';
import 'providers/comparison_provider.dart';
import 'providers/trip_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
  create: (_) => TripProvider()..loadTrips(),
),
        ChangeNotifierProvider(
          create: (_) => CountryProvider()..loadCountries(),
        ),
        ChangeNotifierProvider(
          create: (_) => ComparisonProvider(),
        ),
      ],
      child: const TravelExplorerApp(),
    ),
  );
}

class TravelExplorerApp extends StatelessWidget {
  const TravelExplorerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Travel Explorer',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
        ),
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const ExploreScreen(),
    );
  }
}


