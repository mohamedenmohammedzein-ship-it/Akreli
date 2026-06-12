import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/car.dart';
import '../providers/car_provider.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cars = context.watch<CarProvider>().cars;

    return Scaffold(
      appBar: AppBar(title: const Text('Administration')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddCarDialog(context),
        icon: const Icon(Icons.add),
        label: const Text('Voiture'),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: cars.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final car = cars[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      car.imageUrl,
                      width: 74,
                      height: 56,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 74,
                        height: 56,
                        color: Theme.of(context)
                            .colorScheme
                            .surfaceContainerHighest,
                        child: const Icon(Icons.directions_car),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${car.brand} ${car.name}',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.w800),
                        ),
                        Text('${car.location} - ${car.pricePerDay} MRU/j'),
                      ],
                    ),
                  ),
                  Switch(
                    value: car.isAvailable,
                    onChanged: (_) {
                      context.read<CarProvider>().toggleAvailability(car.id);
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _showAddCarDialog(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final brand = TextEditingController();
    final model = TextEditingController();
    final location = TextEditingController(text: 'Nouakchott');
    final price = TextEditingController(text: '1500');
    CarCategory category = CarCategory.economy;

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: const Text('Ajouter une voiture'),
              content: Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextFormField(
                        controller: brand,
                        decoration: const InputDecoration(labelText: 'Marque'),
                        validator: _required,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: model,
                        decoration: const InputDecoration(labelText: 'Modele'),
                        validator: _required,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: location,
                        decoration:
                            const InputDecoration(labelText: 'Localisation'),
                        validator: _required,
                      ),
                      const SizedBox(height: 10),
                      TextFormField(
                        controller: price,
                        keyboardType: TextInputType.number,
                        decoration:
                            const InputDecoration(labelText: 'Prix MRU/j'),
                        validator: (value) {
                          if (int.tryParse(value ?? '') == null) {
                            return 'Prix invalide.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 10),
                      DropdownButtonFormField<CarCategory>(
                        initialValue: category,
                        decoration:
                            const InputDecoration(labelText: 'Categorie'),
                        items: CarCategory.values
                            .map(
                              (value) => DropdownMenuItem(
                                value: value,
                                child: Text(value.name),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) setState(() => category = value);
                        },
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: const Text('Annuler'),
                ),
                FilledButton(
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;
                    final car = Car(
                      id: 'admin-${DateTime.now().millisecondsSinceEpoch}',
                      name: model.text.trim(),
                      brand: brand.text.trim(),
                      category: category,
                      location: location.text.trim(),
                      pricePerDay: int.parse(price.text),
                      rating: 4.6,
                      reviewCount: 0,
                      seats: 5,
                      transmission: 'Automatique',
                      fuelType: category == CarCategory.electric
                          ? 'Electrique'
                          : 'Essence',
                      imageUrl:
                          'https://images.unsplash.com/photo-1503376780353-7e6692767b70?auto=format&fit=crop&w=900&q=80',
                      isAvailable: true,
                      features: const ['Climatisation', 'Bluetooth', 'GPS'],
                    );
                    context.read<CarProvider>().addCar(car);
                    Navigator.of(dialogContext).pop();
                  },
                  child: const Text('Ajouter'),
                ),
              ],
            );
          },
        );
      },
    );

    brand.dispose();
    model.dispose();
    location.dispose();
    price.dispose();
  }

  String? _required(String? value) {
    if ((value ?? '').trim().isEmpty) return 'Champ obligatoire.';
    return null;
  }
}
