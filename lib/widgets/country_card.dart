
import 'package:flutter/material.dart';
import '../models/country.dart';
import '../screens/country_details_screen.dart';

class CountryCard extends StatelessWidget {
  final Country country;
  final bool isFavorite;
  final bool isSelectedForComparison;
  final VoidCallback? onTap;
  final VoidCallback? onFavoritePressed;
  final VoidCallback? onComparePressed;

  const CountryCard({
    super.key,
    required this.country,
    this.isFavorite = false,
    this.isSelectedForComparison = false,
    this.onTap,
    this.onFavoritePressed,
    this.onComparePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap ?? () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CountryDetailsScreen(
                country: country,
              ),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: country.flag != null
                          ? Image.network(
                              country.flag!,
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(Icons.flag, size: 45);
                              },
                            )
                          : const Icon(Icons.flag, size: 45),
                    ),

                    Positioned(
                      top: 0,
                      right: 0,
                      child: IconButton(
                        onPressed: onFavoritePressed,
                        icon: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          color: isFavorite ? Colors.red : Colors.grey,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 0,
                      left: 0,
                      child: IconButton(
                        tooltip: 'Select for comparison',
                        onPressed: onComparePressed,
                        icon: Icon(
                          isSelectedForComparison
                              ? Icons.check_circle
                              : Icons.compare_arrows,
                          color: isSelectedForComparison
                              ? Colors.teal
                              : Colors.grey,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 8),

              Text(
                country.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                'Population: ${country.population ?? "Unknown"}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

