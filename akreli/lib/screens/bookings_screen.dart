import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/booking.dart';
import '../providers/booking_provider.dart';

class BookingsScreen extends StatelessWidget {
  const BookingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final bookings = context.watch<BookingProvider>().bookings;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.myBookings)),
      body: bookings.isEmpty
          ? Center(child: Text(l10n.noBookings))
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: bookings.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) =>
                  _BookingCard(booking: bookings[index]),
            ),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.booking});
  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final statusLabel = switch (booking.status) {
      BookingStatus.confirmed => l10n.statusConfirmed,
      BookingStatus.pending => l10n.statusPending,
      BookingStatus.cancelled => l10n.statusCancelled,
      BookingStatus.completed => l10n.statusCompleted,
    };
    final statusColor = switch (booking.status) {
      BookingStatus.confirmed => colorScheme.primaryContainer,
      BookingStatus.pending => colorScheme.tertiaryContainer,
      BookingStatus.cancelled => colorScheme.errorContainer,
      BookingStatus.completed => colorScheme.surfaceContainerHighest,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Expanded(
                child: Text('${booking.car.brand} ${booking.car.name}',
                    style: theme.textTheme.titleMedium
                        ?.copyWith(fontWeight: FontWeight.w800))),
            DecoratedBox(
              decoration: BoxDecoration(
                  color: statusColor, borderRadius: BorderRadius.circular(8)),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                child: Text(statusLabel, style: theme.textTheme.labelSmall),
              ),
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            const Icon(Icons.calendar_today_outlined, size: 16),
            const SizedBox(width: 6),
            Text('${_fmt(booking.pickupDate)} → ${_fmt(booking.returnDate)}'),
          ]),
          const SizedBox(height: 4),
          Row(children: [
            const Icon(Icons.payments_outlined, size: 16),
            const SizedBox(width: 6),
            Text(
                '${booking.totalPrice} MRU · ${booking.totalDays} ${l10n.days(booking.totalDays)}'),
          ]),
          const SizedBox(height: 4),
          Row(children: [
            Icon(
              booking.paymentStatus == PaymentStatus.paid
                  ? Icons.verified_outlined
                  : Icons.pending_outlined,
              size: 16,
            ),
            const SizedBox(width: 6),
            Expanded(
              child: Text(
                '${booking.paymentMethod} · ${_paymentLabel(booking.paymentStatus)}',
              ),
            ),
          ]),
          const SizedBox(height: 4),
          Row(children: [
            Icon(
              booking.isSynced ? Icons.cloud_done_outlined : Icons.cloud_off,
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(booking.isSynced ? 'Synchronisee API' : 'Locale uniquement'),
          ]),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.end,
            children: [
              OutlinedButton.icon(
                onPressed: () => _showReceipt(context),
                icon: const Icon(Icons.receipt_long_outlined, size: 18),
                label: const Text('Recu'),
              ),
              if (booking.status == BookingStatus.confirmed)
                OutlinedButton.icon(
                  onPressed: () {
                    context.read<BookingProvider>().markCompleted(booking.id);
                  },
                  icon: const Icon(Icons.done_all_outlined, size: 18),
                  label: const Text('Terminer'),
                ),
            ],
          ),
          if (booking.status != BookingStatus.cancelled) ...[
            Align(
              alignment: Alignment.centerRight,
              child: TextButton.icon(
                style: TextButton.styleFrom(foregroundColor: colorScheme.error),
                onPressed: () {
                  context.read<BookingProvider>().cancelBooking(booking.id);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(l10n.bookingCancelled)),
                  );
                },
                icon: const Icon(Icons.cancel_outlined, size: 18),
                label: Text(l10n.cancel),
              ),
            ),
          ],
        ]),
      ),
    );
  }

  String _fmt(DateTime d) => '${d.day}/${d.month}/${d.year}';

  String _paymentLabel(PaymentStatus status) {
    return switch (status) {
      PaymentStatus.pending => 'Paiement en attente',
      PaymentStatus.paid => 'Paiement valide',
      PaymentStatus.failed => 'Paiement echoue',
    };
  }

  void _showReceipt(BuildContext context) {
    final receipt = '''
AKRELI - RECU DE RESERVATION

Reference: ${booking.receiptNumber ?? booking.id}
Vehicule: ${booking.car.brand} ${booking.car.name}
Periode: ${_fmt(booking.pickupDate)} - ${_fmt(booking.returnDate)}
Duree: ${booking.totalDays} jours
Montant: ${booking.totalPrice} MRU
Paiement: ${booking.paymentMethod}
Statut: ${_paymentLabel(booking.paymentStatus)}
Sync API: ${booking.isSynced ? booking.remoteId : 'Non synchronise'}
''';

    showDialog<void>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Recu partageable'),
          content: SelectableText(receipt),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Fermer'),
            ),
          ],
        );
      },
    );
  }
}
