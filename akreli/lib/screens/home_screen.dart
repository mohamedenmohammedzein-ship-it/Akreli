import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/car.dart';
import '../models/user_profile.dart';
import '../providers/booking_provider.dart';
import '../providers/car_provider.dart';
import '../providers/locale_provider.dart';
import '../services/user_service.dart';
import '../widgets/car_card.dart';
import 'car_details_screen.dart';
import 'bookings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    this.userService = const UserService(),
  });

  final UserService userService;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  CarCategory? _selectedCategory;
  int _maxPrice = 3500;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final user = widget.userService.getCurrentUser();
    final carProvider = context.watch<CarProvider>();
    final bookingCount = context.watch<BookingProvider>().bookings.length;

    final cars = carProvider.searchCars(
      query: _searchController.text,
      category: _selectedCategory,
      maxPrice: _maxPrice,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          Stack(
            children: [
              IconButton(
                tooltip: l10n.myBookings,
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                      builder: (_) => const BookingsScreen()),
                ),
                icon: const Icon(Icons.bookmark_border_outlined),
              ),
              if (bookingCount > 0)
                Positioned(
                  right: 6,
                  top: 6,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.error,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Text(
                        '$bookingCount',
                        style: const TextStyle(
                            color: Colors.white, fontSize: 10),
                      ),
                    ),
                  ),
                ),
            ],
          ),
          IconButton(
            tooltip: l10n.account,
            onPressed: () => _showProfile(user),
            icon: const Icon(Icons.person_outline),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: carProvider.refresh,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              l10n.homeTitle,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.homeSubtitle,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 18),
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: l10n.searchHint,
                prefixIcon: const Icon(Icons.search),
                border: const OutlineInputBorder(),
              ),
              onChanged: (_) => setState(() {}),
            ),
            const SizedBox(height: 14),
            _CategoryFilter(
              selectedCategory: _selectedCategory,
              onChanged: (category) {
                setState(() => _selectedCategory = category);
              },
            ),
            const SizedBox(height: 8),
            Text(l10n.maxBudget(_maxPrice)),
            Slider(
              value: _maxPrice.toDouble(),
              min: 800,
              max: 4000,
              divisions: 16,
              label: '$_maxPrice MRU',
              onChanged: (value) {
                setState(() => _maxPrice = value.round());
              },
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: _MetricTile(
                    icon: Icons.verified_user_outlined,
                    label: l10n.securePayment,
                    value: '24/7',
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _MetricTile(
                    icon: Icons.star_border,
                    label: l10n.customerReviews,
                    value: '4.8',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            if (carProvider.isLoading)
              const Center(child: CircularProgressIndicator())
            else ...[
              Text(
                l10n.carsAvailable(cars.length),
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: 12),
              if (cars.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Center(child: Text(l10n.noCarsFound)),
                )
              else
                ...cars.map(
                  (car) => CarCard(
                    car: car,
                    onReserve: () => _openCarDetails(car),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }

  void _openCarDetails(Car car) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CarDetailsScreen(car: car),
      ),
    );
  }

  void _showProfile(UserProfile user) {
    final l10n = AppLocalizations.of(context)!;
    final localeProvider = context.read<LocaleProvider>();

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.account,
                  style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.person),
                title: Text(user.fullName),
                subtitle: Text(user.email),
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.phone),
                title: Text(user.phoneNumber),
                subtitle: Text(l10n.historyComingSoon),
              ),
              const Divider(),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.language),
                title: Text(l10n.language),
                trailing: SegmentedButton<String>(
                  segments: const [
                    ButtonSegment(value: 'fr', label: Text('FR')),
                    ButtonSegment(value: 'ar', label: Text('AR')),
                  ],
                  selected: {localeProvider.locale.languageCode},
                  onSelectionChanged: (set) =>
                      localeProvider.setLocale(Locale(set.first)),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _CategoryFilter extends StatelessWidget {
  const _CategoryFilter({
    required this.selectedCategory,
    required this.onChanged,
  });

  final CarCategory? selectedCategory;
  final ValueChanged<CarCategory?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ChoiceChip(
          label: Text(l10n.categoryAll),
          selected: selectedCategory == null,
          onSelected: (_) => onChanged(null),
        ),
        ...CarCategory.values.map((category) {
          return ChoiceChip(
            label: Text(_categoryLabel(l10n, category)),
            selected: selectedCategory == category,
            onSelected: (_) => onChanged(category),
          );
        }),
      ],
    );
  }

  String _categoryLabel(AppLocalizations l10n, CarCategory category) {
    return switch (category) {
      CarCategory.economy => l10n.categoryEco,
      CarCategory.suv => l10n.categorySuv,
      CarCategory.premium => l10n.categoryPremium,
      CarCategory.electric => l10n.categoryElectric,
    };
  }
}

class _MetricTile extends StatelessWidget {
  const _MetricTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon),
            const SizedBox(height: 10),
            Text(value,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    )),
            Text(label),
          ],
        ),
      ),
    );
  }
}