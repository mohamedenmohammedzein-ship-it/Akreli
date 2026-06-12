import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/car_provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/car_card.dart';
import 'car_details_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoritesProvider>().favoriteIds;
    final allCars = context.watch<CarProvider>().cars;
    final favoriteCars =
        allCars.where((car) => favorites.contains(car.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Mes favoris')),
      body: favoriteCars.isEmpty
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.favorite_border,
                      size: 64,
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Aucun favori pour le moment.',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Appuyez sur le coeur d une voiture pour la sauvegarder.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(16),
              children: favoriteCars
                  .map(
                    (car) => CarCard(
                      car: car,
                      onReserve: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => CarDetailsScreen(car: car),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
    );
  }
}
