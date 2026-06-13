import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/booking.dart';
import '../models/car.dart';
import '../providers/auth_provider.dart';
import '../providers/booking_provider.dart';
import '../services/payment_service.dart';
import '../widgets/car_image.dart';
import '../widgets/icon_placeholder.dart';

class CarDetailsScreen extends StatefulWidget {
  const CarDetailsScreen({super.key, required this.car});

  final Car car;

  @override
  State<CarDetailsScreen> createState() => _CarDetailsScreenState();
}

class _CarDetailsScreenState extends State<CarDetailsScreen> {
  DateTime _pickupDate = DateTime.now();
  DateTime _returnDate = DateTime.now().add(const Duration(days: 2));
  final _paymentService = const PaymentService();
  bool _isPaying = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final bookingPreview = Booking(
      id: 'preview',
      car: widget.car,
      pickupDate: _pickupDate,
      returnDate: _returnDate,
      status: BookingStatus.pending,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.car.name),
        actions: [
          IconButton(
            tooltip: l10n.share,
            onPressed: _showShareComingSoon,
            icon: const Icon(Icons.ios_share_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _CarHeroImage(car: widget.car),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${widget.car.brand} ${widget.car.name}',
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.location_on_outlined,
                            size: 18, color: colorScheme.primary),
                        const SizedBox(width: 6),
                        Expanded(child: Text(widget.car.location)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _AvailabilityBadge(isAvailable: widget.car.isAvailable),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                  child: _SpecTile(
                      icon: Icons.event_seat_outlined,
                      label: l10n.seats,
                      value: '${widget.car.seats}')),
              const SizedBox(width: 10),
              Expanded(
                  child: _SpecTile(
                      icon: Icons.settings_outlined,
                      label: l10n.gearbox,
                      value: widget.car.transmission)),
              const SizedBox(width: 10),
              Expanded(
                  child: _SpecTile(
                      icon: Icons.local_gas_station_outlined,
                      label: l10n.energy,
                      value: widget.car.fuelType)),
            ],
          ),
          const SizedBox(height: 18),
          _SectionTitle(
              title: l10n.clientReviews, trailing: '${widget.car.rating} / 5'),
          const SizedBox(height: 10),
          _ReviewSummary(car: widget.car),
          const SizedBox(height: 18),
          _SectionTitle(title: l10n.includedEquipment),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: widget.car.features
                .map((f) => Chip(
                      avatar: const Icon(Icons.check_circle_outline, size: 18),
                      label: Text(f),
                    ))
                .toList(),
          ),
          const SizedBox(height: 20),
          _SectionTitle(title: l10n.yourBooking),
          const SizedBox(height: 10),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  _DateTile(
                      title: l10n.pickup,
                      date: _pickupDate,
                      onTap: () => _selectDate(isPickup: true)),
                  const Divider(height: 18),
                  _DateTile(
                      title: l10n.returnDate,
                      date: _returnDate,
                      onTap: () => _selectDate(isPickup: false)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _PriceBreakdown(booking: bookingPreview),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            border: Border(top: BorderSide(color: colorScheme.outlineVariant)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('${bookingPreview.totalPrice} MRU',
                        style: theme.textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.w800)),
                    Text(
                        '${bookingPreview.totalDays} ${l10n.days(bookingPreview.totalDays)} - ${widget.car.pricePerDay} MRU/j',
                        style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              FilledButton.icon(
                onPressed: widget.car.isAvailable && !_isPaying
                    ? _confirmBooking
                    : null,
                icon: _isPaying
                    ? const SizedBox.square(
                        dimension: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.lock_outline),
                label: Text(_isPaying ? l10n.paying : l10n.confirm),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _selectDate({required bool isPickup}) async {
    final now = DateTime.now();
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: isPickup ? _pickupDate : _returnDate,
      firstDate: DateTime(now.year, now.month, now.day),
      lastDate: now.add(const Duration(days: 365)),
    );
    if (selectedDate == null) return;
    setState(() {
      if (isPickup) {
        _pickupDate = selectedDate;
        if (!_returnDate.isAfter(_pickupDate)) {
          _returnDate = _pickupDate.add(const Duration(days: 1));
        }
      } else {
        _returnDate = selectedDate.isAfter(_pickupDate)
            ? selectedDate
            : _pickupDate.add(const Duration(days: 1));
      }
    });
  }

  Future<void> _confirmBooking() async {
    final l10n = AppLocalizations.of(context);
    final preview = Booking(
      id: 'preview',
      car: widget.car,
      pickupDate: _pickupDate,
      returnDate: _returnDate,
      status: BookingStatus.pending,
    );
    final bankiliPhone = await _askBankiliPhone(preview.totalPrice);
    if (bankiliPhone == null) return;

    setState(() => _isPaying = true);
    final payment = await _paymentService.payWithBankili(
      phoneNumber: bankiliPhone,
      amount: preview.totalPrice,
    );
    if (!mounted) return;
    setState(() => _isPaying = false);

    if (!payment.isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l10n.invalidBankiliNumber)),
      );
      return;
    }

    final authToken = context.read<AuthProvider>().token;
    final booking = await context.read<BookingProvider>().addBooking(
          car: widget.car,
          pickupDate: _pickupDate,
          returnDate: _returnDate,
          paymentMethod: 'Bankili ${payment.reference}',
          paymentStatus: PaymentStatus.paid,
          authToken: authToken,
        );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
          content: Text(l10n.bookingConfirmed(booking.id, booking.totalPrice))),
    );
    Navigator.of(context).pop();
  }

  void _showShareComingSoon() {
    final l10n = AppLocalizations.of(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.shareReceiptAfterBooking)),
    );
  }

  Future<String?> _askBankiliPhone(int amount) async {
    final l10n = AppLocalizations.of(context);
    final controller = TextEditingController(text: '+222 ');
    final result = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.fromLTRB(
            20,
            8,
            20,
            20 + MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.bankiliPayment,
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: IconPlaceholder(
                      icon: Icons.account_balance_wallet_outlined,
                      label: l10n.bankili,
                      compact: true,
                      iconSize: 28,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: IconPlaceholder(
                      icon: Icons.verified_user_outlined,
                      label: l10n.apiValidation,
                      compact: true,
                      iconSize: 28,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: IconPlaceholder(
                      icon: Icons.receipt_long_outlined,
                      label: l10n.receipt,
                      compact: true,
                      iconSize: 28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Text(l10n.amountToPay(amount)),
              const SizedBox(height: 12),
              TextField(
                controller: controller,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: l10n.bankiliNumber,
                  prefixIcon: const Icon(Icons.phone_android),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => Navigator.of(context).pop(controller.text),
                  icon: const Icon(Icons.lock_outline),
                  label: Text(l10n.payAndBook),
                ),
              ),
            ],
          ),
        );
      },
    );
    controller.dispose();
    return result;
  }
}

class _CarHeroImage extends StatelessWidget {
  const _CarHeroImage({required this.car});
  final Car car;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: Stack(
          fit: StackFit.expand,
          children: [
            CarImage(
              imageUrl: car.imageUrl,
              placeholderLabel: '${car.brand} ${car.name}',
              iconSize: 72,
            ),
            Positioned(
              left: 12,
              bottom: 12,
              child: DecoratedBox(
                decoration: BoxDecoration(
                    color: colorScheme.surface.withValues(alpha: 0.92),
                    borderRadius: BorderRadius.circular(8)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    Icon(Icons.star, size: 18, color: colorScheme.primary),
                    const SizedBox(width: 6),
                    Text('${car.rating} (${car.reviewCount})'),
                  ]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AvailabilityBadge extends StatelessWidget {
  const _AvailabilityBadge({required this.isAvailable});
  final bool isAvailable;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colorScheme = Theme.of(context).colorScheme;
    final bg =
        isAvailable ? colorScheme.primaryContainer : colorScheme.errorContainer;
    final fg = isAvailable
        ? colorScheme.onPrimaryContainer
        : colorScheme.onErrorContainer;
    return DecoratedBox(
      decoration:
          BoxDecoration(color: bg, borderRadius: BorderRadius.circular(8)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Text(isAvailable ? l10n.available : l10n.unavailable,
            style: Theme.of(context)
                .textTheme
                .labelLarge
                ?.copyWith(color: fg, fontWeight: FontWeight.w700)),
      ),
    );
  }
}

class _SpecTile extends StatelessWidget {
  const _SpecTile(
      {required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(icon, size: 22),
          const SizedBox(height: 10),
          Text(value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.titleSmall
                  ?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall),
        ]),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title, this.trailing});
  final String title;
  final String? trailing;

  @override
  Widget build(BuildContext context) {
    return Row(children: [
      Expanded(
          child: Text(title,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800))),
      if (trailing != null)
        Text(trailing!, style: Theme.of(context).textTheme.labelLarge),
    ]);
  }
}

class _ReviewSummary extends StatelessWidget {
  const _ReviewSummary({required this.car});
  final Car car;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(children: [
          Icon(Icons.star, color: theme.colorScheme.primary),
          const SizedBox(width: 10),
          Expanded(
              child: Text(l10n.verifiedReviews(car.reviewCount),
                  style: theme.textTheme.bodyMedium)),
        ]),
      ),
    );
  }
}

class _PriceBreakdown extends StatelessWidget {
  const _PriceBreakdown({required this.booking});
  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    return Card(
      color: theme.colorScheme.surfaceContainerLow,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          _PriceRow(
              label: l10n.priceTimesDays(
                  booking.car.pricePerDay, booking.totalDays),
              value: '${booking.totalPrice} MRU'),
          const SizedBox(height: 10),
          _PriceRow(label: l10n.serviceFeesIncluded, value: l10n.included),
          const Divider(height: 24),
          _PriceRow(
              label: l10n.totalToPay,
              value: '${booking.totalPrice} MRU',
              isTotal: true),
        ]),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow(
      {required this.label, required this.value, this.isTotal = false});
  final String label;
  final String value;
  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final textStyle = isTotal
        ? Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w800)
        : Theme.of(context).textTheme.bodyMedium;
    return Row(children: [
      Expanded(child: Text(label, style: textStyle)),
      Text(value, style: textStyle),
    ]);
  }
}

class _DateTile extends StatelessWidget {
  const _DateTile(
      {required this.title, required this.date, required this.onTap});
  final String title;
  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          const Icon(Icons.calendar_today_outlined),
          const SizedBox(width: 12),
          Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                Text(title),
                const SizedBox(height: 2),
                Text('${date.day}/${date.month}/${date.year}',
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700)),
              ])),
          const Icon(Icons.chevron_right),
        ]),
      ),
    );
  }
}
