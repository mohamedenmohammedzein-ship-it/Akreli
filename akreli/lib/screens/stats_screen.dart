import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/booking.dart';
import '../providers/booking_provider.dart';
import '../providers/car_provider.dart';
import '../widgets/icon_placeholder.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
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

    final crossAxisCount = MediaQuery.sizeOf(context).width > 700 ? 3 : 2;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.statistics)),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: crossAxisCount == 3 ? 1.2 : 0.92,
        children: [
          _StatTile(
            icon: Icons.directions_car_outlined,
            label: l10n.cars,
            value: '${cars.length}',
            detail: l10n.availableCount(availableCars),
          ),
          _StatTile(
            icon: Icons.bookmark_added_outlined,
            label: l10n.bookingsLabel,
            value: '${bookings.length}',
            detail: l10n.confirmedCount(confirmed),
          ),
          _StatTile(
            icon: Icons.done_all_outlined,
            label: l10n.completedLabel,
            value: '$completed',
            detail: l10n.completedDetail,
          ),
          _StatTile(
            icon: Icons.cancel_outlined,
            label: l10n.cancelledLabel,
            value: '$cancelled',
            detail: l10n.cancelledDetail,
          ),
          _StatTile(
            icon: Icons.payments_outlined,
            label: l10n.revenue,
            value: '$revenue',
            detail: l10n.revenueDetail,
          ),
          _StatTile(
            icon: Icons.cloud_done_outlined,
            label: l10n.synchronization,
            value: '${bookings.where((booking) => booking.isSynced).length}',
            detail: l10n.apiBookings,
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
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IconPlaceholder(
              icon: icon,
              label: label,
              compact: true,
              iconSize: 26,
            ),
            const Spacer(),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              detail,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}
