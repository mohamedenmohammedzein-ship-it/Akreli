import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';

import '../l10n/app_localizations.dart';
import '../models/car.dart';
import '../providers/car_provider.dart';
import '../services/car_image_service.dart';
import '../widgets/car_image.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final cars = context.watch<CarProvider>().cars;

    final body = ListView.separated(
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
                  child: CarImage(
                    imageUrl: car.imageUrl,
                    placeholderLabel: '${car.brand} ${car.name}',
                    width: 74,
                    height: 56,
                    iconSize: 28,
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
                      Text(
                          '${car.location} - ${l10n.perDay(car.pricePerDay)}'),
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
    );

    if (embedded) {
      return Scaffold(
        primary: false,
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddCarDialog(context),
          icon: const Icon(Icons.add),
          label: Text(l10n.car),
        ),
        body: body,
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(l10n.administration)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showAddCarDialog(context),
        icon: const Icon(Icons.add),
        label: Text(l10n.car),
      ),
      body: body,
    );
  }

  Future<void> _showAddCarDialog(BuildContext context) async {
    final carProvider = context.read<CarProvider>();
    const imageService = CarImageService();

    final formData = await showDialog<_AddCarFormData>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => const _AddCarDialog(),
    );

    if (formData == null || !context.mounted) return;

    final carId = 'admin-${DateTime.now().millisecondsSinceEpoch}';
    final resolvedImageUrl = await imageService.resolveImageUrl(
      carId: carId,
      pickedImagePath: formData.pickedImagePath,
      remoteUrlInput: formData.imageUrlInput,
    );

    await carProvider.addCar(
      Car(
        id: carId,
        name: formData.model,
        brand: formData.brand,
        category: formData.category,
        location: formData.location,
        pricePerDay: formData.price,
        rating: 4.6,
        reviewCount: 0,
        seats: 5,
        transmission: 'Automatique',
        fuelType: formData.category == CarCategory.electric
            ? 'Electrique'
            : 'Essence',
        imageUrl: resolvedImageUrl,
        isAvailable: true,
        features: const ['Climatisation', 'Bluetooth', 'GPS'],
      ),
    );
  }
}

class _AddCarFormData {
  const _AddCarFormData({
    required this.brand,
    required this.model,
    required this.location,
    required this.price,
    required this.category,
    required this.imageUrlInput,
    this.pickedImagePath,
  });

  final String brand;
  final String model;
  final String location;
  final int price;
  final CarCategory category;
  final String imageUrlInput;
  final String? pickedImagePath;
}

class _AddCarDialog extends StatefulWidget {
  const _AddCarDialog();

  @override
  State<_AddCarDialog> createState() => _AddCarDialogState();
}

class _AddCarDialogState extends State<_AddCarDialog> {
  final _formKey = GlobalKey<FormState>();
  final _brand = TextEditingController();
  final _model = TextEditingController();
  final _location = TextEditingController(text: 'Nouakchott');
  final _price = TextEditingController(text: '1500');
  final _imageUrl = TextEditingController();

  CarCategory _category = CarCategory.economy;
  String? _pickedImagePath;
  String _previewImageUrl = CarImage.defaultAsset;

  @override
  void dispose() {
    _brand.dispose();
    _model.dispose();
    _location.dispose();
    _price.dispose();
    _imageUrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final image = await ImagePicker().pickImage(source: ImageSource.gallery);
    if (image == null || !mounted) return;

    setState(() {
      _pickedImagePath = image.path;
      _previewImageUrl = image.path;
      _imageUrl.clear();
    });
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    Navigator.of(context).pop(
      _AddCarFormData(
        brand: _brand.text.trim(),
        model: _model.text.trim(),
        location: _location.text.trim(),
        price: int.parse(_price.text),
        category: _category,
        imageUrlInput: _imageUrl.text.trim(),
        pickedImagePath: _pickedImagePath,
      ),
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

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final maxHeight = MediaQuery.sizeOf(context).height * 0.85;
    final previewLabel = [
      _brand.text.trim(),
      _model.text.trim(),
    ].where((value) => value.isNotEmpty).join(' ');

    return Dialog(
      insetPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 480, maxHeight: maxHeight),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
              child: Text(
                l10n.addCar,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            Flexible(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          height: 140,
                          child: CarImage(
                            imageUrl: _previewImageUrl,
                            placeholderLabel: previewLabel.isEmpty
                                ? l10n.photoPreview
                                : previewLabel,
                            iconSize: 48,
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      OutlinedButton.icon(
                        onPressed: _pickImage,
                        icon: const Icon(Icons.photo_library_outlined),
                        label: Text(l10n.choosePhoto),
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _imageUrl,
                        decoration: InputDecoration(
                          labelText: l10n.photoUrlOptional,
                          hintText: 'https://mon-site.com/voiture.jpg',
                        ),
                        onChanged: (value) {
                          final trimmed = value.trim();
                          setState(() {
                            _pickedImagePath = null;
                            _previewImageUrl = trimmed.isEmpty
                                ? CarImage.defaultAsset
                                : trimmed;
                          });
                        },
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _brand,
                        decoration: InputDecoration(labelText: l10n.brand),
                        validator: _required,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _model,
                        decoration: InputDecoration(labelText: l10n.model),
                        validator: _required,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _location,
                        decoration:
                            InputDecoration(labelText: l10n.location),
                        validator: _required,
                      ),
                      const SizedBox(height: 12),
                      TextFormField(
                        controller: _price,
                        keyboardType: TextInputType.number,
                        decoration:
                            InputDecoration(labelText: l10n.pricePerDayLabel),
                        validator: (value) {
                          if (int.tryParse(value ?? '') == null) {
                            return l10n.invalidPrice;
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 12),
                      DropdownButtonFormField<CarCategory>(
                        initialValue: _category,
                        decoration: InputDecoration(labelText: l10n.category),
                        items: CarCategory.values
                            .map(
                              (value) => DropdownMenuItem(
                                value: value,
                                child: Text(_categoryLabel(l10n, value)),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {
                          if (value != null) {
                            setState(() => _category = value);
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(l10n.cancel),
                  ),
                  const SizedBox(width: 8),
                  FilledButton(
                    onPressed: _submit,
                    child: Text(l10n.add),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String? _required(String? value) {
    final l10n = AppLocalizations.of(context);
    if ((value ?? '').trim().isEmpty) return l10n.requiredField;
    return null;
  }
}
