
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:travel_explorer/main.dart';
import 'package:travel_explorer/providers/country_provider.dart';
import 'package:travel_explorer/providers/comparison_provider.dart';
import 'package:travel_explorer/providers/trip_provider.dart';

void main() {
  testWidgets('Travel Explorer app launches', (tester) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => CountryProvider()),
          ChangeNotifierProvider(create: (_) => ComparisonProvider()),
          ChangeNotifierProvider(create: (_) => TripProvider()),
        ],
        child: const TravelExplorerApp(),
      ),
    );

    await tester.pump();

    expect(find.text('Explore'), findsWidgets);
  });
}
