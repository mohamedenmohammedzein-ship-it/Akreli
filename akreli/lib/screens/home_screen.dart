import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/car.dart';
import '../providers/auth_provider.dart';
import '../providers/booking_provider.dart';
import '../providers/car_provider.dart';
import '../providers/favorites_provider.dart';
import '../widgets/car_card.dart';
import '../widgets/icon_placeholder.dart';
import 'admin_screen.dart';
import 'car_details_screen.dart';
import 'bookings_screen.dart';
import 'favorites_screen.dart';
import 'profile_screen.dart';
import 'stats_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  CarCategory? _selectedCategory;
  int _maxPrice = 5500;
  String? _selectedLocation;
  bool _showUnavailable = false;
  bool _didShowReminder = false;
  int _navIndex = 0;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final user = context.watch<AuthProvider>().user;
    final authToken = context.watch<AuthProvider>().token;
    final carProvider = context.watch<CarProvider>();
    final bookingProvider = context.watch<BookingProvider>();
    final bookingCount = bookingProvider.bookings.length;
    final favCount = context.watch<FavoritesProvider>().favoriteIds.length;

    if (!_didShowReminder && bookingProvider.dueReminders.isNotEmpty) {
      _didShowReminder = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final reminder = bookingProvider.dueReminders.first;
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              l10n.reminderMessage(
                reminder.car.brand,
                reminder.car.name,
                reminder.pickupDate.day,
                reminder.pickupDate.month,
                reminder.pickupDate.year,
              ),
            ),
          ),
        );
      });
    }

    final cars = carProvider.searchCars(
      query: _searchController.text,
      category: _selectedCategory,
      maxPrice: _maxPrice,
      location: _selectedLocation,
      showUnavailable: _showUnavailable,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(_appBarTitle(l10n)),
        actions: _navIndex == 0
            ? [
                IconButton(
                  tooltip: l10n.statsTooltip,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => const StatsScreen(),
                    ),
                  ),
                  icon: const Icon(Icons.bar_chart_outlined),
                ),
                IconButton(
                  tooltip: l10n.syncTooltip,
                  onPressed: () async {
                    await context
                        .read<BookingProvider>()
                        .syncWithRemote(authToken);
                    if (!context.mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.syncComplete)),
                    );
                  },
                  icon: const Icon(Icons.cloud_sync_outlined),
                ),
              ]
            : null,
      ),
      body: IndexedStack(
        index: _navIndex,
        children: [
          RefreshIndicator(
            onRefresh: carProvider.refresh,
            child: _buildHomeBody(context, l10n, cars, carProvider),
          ),
          const FavoritesScreen(embedded: true),
          const BookingsScreen(embedded: true),
          const AdminScreen(embedded: true),
          if (user != null)
            ProfileScreen(user: user, embedded: true)
          else
            Center(child: Text(l10n.loginToSeeProfile)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (index) => setState(() => _navIndex = index),
        destinations: [
          NavigationDestination(
            icon: const Icon(Icons.home_outlined),
            selectedIcon: const Icon(Icons.home),
            label: l10n.navHome,
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: favCount > 0,
              label: Text('$favCount'),
              child: const Icon(Icons.favorite_border_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: favCount > 0,
              label: Text('$favCount'),
              child: const Icon(Icons.favorite),
            ),
            label: l10n.navFavorites,
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: bookingCount > 0,
              label: Text('$bookingCount'),
              child: const Icon(Icons.bookmark_border_outlined),
            ),
            selectedIcon: Badge(
              isLabelVisible: bookingCount > 0,
              label: Text('$bookingCount'),
              child: const Icon(Icons.bookmark),
            ),
            label: l10n.navBookings,
          ),
          NavigationDestination(
            icon: const Icon(Icons.admin_panel_settings_outlined),
            selectedIcon: const Icon(Icons.admin_panel_settings),
            label: l10n.navAdmin,
          ),
          NavigationDestination(
            icon: const Icon(Icons.person_outline),
            selectedIcon: const Icon(Icons.person),
            label: l10n.navProfile,
          ),
        ],
      ),
    );
  }

  String _appBarTitle(AppLocalizations l10n) {
    return switch (_navIndex) {
      0 => l10n.appTitle,
      1 => l10n.myFavorites,
      2 => l10n.myBookings,
      3 => l10n.administration,
      _ => l10n.account,
    };
  }

  Widget _buildHomeBody(
    BuildContext context,
    AppLocalizations l10n,
    List<Car> cars,
    CarProvider carProvider,
  ) {
    return ListView(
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
            suffixIcon: _searchController.text.isNotEmpty
                ? IconButton(
                    icon: const Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      setState(() {});
                    },
                  )
                : null,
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
        const SizedBox(height: 12),
        _LocationFilter(
          l10n: l10n,
          locations: carProvider.locations,
          selectedLocation: _selectedLocation,
          onChanged: (loc) => setState(() => _selectedLocation = loc),
        ),
        const SizedBox(height: 8),
        Text(l10n.maxBudget(_maxPrice)),
        Slider(
          value: _maxPrice.toDouble(),
          min: 800,
          max: 6000,
          divisions: 26,
          label: '$_maxPrice MRU',
          onChanged: (value) {
            setState(() => _maxPrice = value.round());
          },
        ),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.showUnavailable),
          value: _showUnavailable,
          onChanged: (val) => setState(() => _showUnavailable = val),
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
    );
  }

  void _openCarDetails(Car car) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CarDetailsScreen(car: car),
      ),
    );
  }
}

class _LocationFilter extends StatelessWidget {
  const _LocationFilter({
    required this.l10n,
    required this.locations,
    required this.selectedLocation,
    required this.onChanged,
  });

  final AppLocalizations l10n;
  final List<String> locations;
  final String? selectedLocation;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.pickupZone, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 6),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            ChoiceChip(
              label: Text(l10n.allZones),
              selected: selectedLocation == null,
              onSelected: (_) => onChanged(null),
            ),
            ...locations.map((loc) => ChoiceChip(
                  label: Text(loc),
                  selected: selectedLocation == loc,
                  onSelected: (_) => onChanged(loc),
                )),
          ],
        ),
      ],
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
    final l10n = AppLocalizations.of(context);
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
            IconPlaceholder(
              icon: icon,
              label: label,
              compact: true,
              iconSize: 28,
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
