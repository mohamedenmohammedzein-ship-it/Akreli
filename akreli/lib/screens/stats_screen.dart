import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/booking.dart';
import '../providers/booking_provider.dart';
import '../providers/car_provider.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cars = context.watch<CarProvider>().cars;
    final bookings = context.watch<BookingProvider>().bookings;
    final confirmed = bookings
        .where((booking) => booking.status == BookingStatus.confirmed)
        .length;
    final completed = bookings
        .where((booking) => booking.status == BookingStatus.completed)
        .length;
    final cancelled = bookings
        .where((booking) => booking.status == BookingStatus.cancelled)
        .length;
    final revenue = bookings
        .where((booking) => booking.paymentStatus == PaymentStatus.paid)
        .fold<int>(0, (sum, booking) => sum + booking.totalPrice);
    final availableCars = cars.where((car) => car.isAvailable).length;

    return Scaffold(
      appBar: AppBar(title: const Text('Statistiques')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: MediaQuery.sizeOf(context).width > 700 ? 3 : 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 1.25,
        children: [
          _StatTile(
            icon: Icons.directions_car_outlined,
            label: 'Voitures',
            value: '${cars.length}',
            detail: '$availableCars disponibles',
          ),
          _StatTile(
            icon: Icons.bookmark_added_outlined,
            label: 'Reservations',
            value: '${bookings.length}',
            detail: '$confirmed confirmees',
          ),
          _StatTile(
            icon: Icons.done_all_outlined,
            label: 'Terminees',
            value: '$completed',
            detail: 'Locations cloturees',
          ),
          _StatTile(
            icon: Icons.cancel_outlined,
            label: 'Annulees',
            value: '$cancelled',
            detail: 'Historique conserve',
          ),
          _StatTile(
            icon: Icons.payments_outlined,
            label: 'Revenus',
            value: '$revenue',
            detail: 'MRU payes',
          ),
          _StatTile(
            icon: Icons.cloud_done_outlined,
            label: 'Synchronisation',
            value: '${bookings.where((booking) => booking.isSynced).length}',
            detail: 'Reservations API',
          ),
        ],
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.detail,
  });

  final IconData icon;
  final String label;
  final String value;
  final String detail;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: theme.colorScheme.primary),
            const Spacer(),
            Text(
              value,
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(label, style: theme.textTheme.titleSmall),
            Text(detail, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}
