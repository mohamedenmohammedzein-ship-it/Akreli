import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../models/car.dart';

class CarCard extends StatelessWidget {
  const CarCard({super.key, required this.car, required this.onReserve});

  final Car car;
  final VoidCallback onReserve;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: Image.network(car.imageUrl, fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                    color: Theme.of(context).colorScheme.surfaceContainerHighest,
                    child: const Icon(Icons.directions_car, size: 64))),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('${car.brand} ${car.name}',
                        style: Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height: 4),
                    Row(children: [
                      const Icon(Icons.location_on_outlined, size: 16),
                      const SizedBox(width: 4),
                      Expanded(child: Text(car.location)),
                    ]),
                  ])),
                  Text('${car.pricePerDay} MRU/j',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                ],
              ),
              const SizedBox(height: 12),
              Wrap(spacing: 8, runSpacing: 8, children: [
                _InfoChip(icon: Icons.event_seat, label: '${car.seats} ${l10n.seats.toLowerCase()}'),
                _InfoChip(icon: Icons.settings, label: car.transmission),
                _InfoChip(icon: Icons.local_gas_station, label: car.fuelType),
                _InfoChip(icon: Icons.star, label: '${car.rating} (${car.reviewCount})'),
              ]),
              const SizedBox(height: 14),
              FilledButton.icon(
                onPressed: onReserve,
                icon: const Icon(Icons.calendar_month),
                label: Text(l10n.reserveNow),
              ),
            ]),
          ),
        ],
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16),
      label: Text(label),
      padding: EdgeInsets.zero,
    );
  }
}