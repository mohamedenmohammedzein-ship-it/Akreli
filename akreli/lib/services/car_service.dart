import '../models/car.dart';

class CarService {
  const CarService();

  List<Car> getAvailableCars() {
    return const [
      Car(
        id: 'c1',
        name: 'Corolla Cross',
        brand: 'Toyota',
        category: CarCategory.suv,
        location: 'Nouakchott Centre',
        pricePerDay: 1800,
        rating: 4.8,
        reviewCount: 124,
        seats: 5,
        transmission: 'Automatique',
        fuelType: 'Hybride',
        imageUrl:
            'https://images.unsplash.com/photo-1550355291-bbee04a92027?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['Climatisation', 'Bluetooth', 'Camera recul'],
      ),
      Car(
        id: 'c2',
        name: 'Model 3',
        brand: 'Tesla',
        category: CarCategory.electric,
        location: 'Tevragh Zeina',
        pricePerDay: 3200,
        rating: 4.9,
        reviewCount: 89,
        seats: 5,
        transmission: 'Automatique',
        fuelType: 'Electrique',
        imageUrl:
            'https://images.unsplash.com/photo-1560958089-b8a1929cea89?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['Autopilot', 'GPS', 'Recharge incluse'],
      ),
      Car(
        id: 'c3',
        name: 'Clio',
        brand: 'Renault',
        category: CarCategory.economy,
        location: 'Aeroport Oumtounsy',
        pricePerDay: 950,
        rating: 4.5,
        reviewCount: 201,
        seats: 5,
        transmission: 'Manuelle',
        fuelType: 'Essence',
        imageUrl:
            'https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['Economique', 'USB', 'Faible consommation'],
      ),
    ];
  }

  List<Car> searchCars({
    required String query,
    required CarCategory? category,
    required int maxPrice,
  }) {
    final normalizedQuery = query.trim().toLowerCase();

    return getAvailableCars().where((car) {
      final matchesQuery = normalizedQuery.isEmpty ||
          car.name.toLowerCase().contains(normalizedQuery) ||
          car.brand.toLowerCase().contains(normalizedQuery) ||
          car.location.toLowerCase().contains(normalizedQuery);
      final matchesCategory = category == null || car.category == category;
      final matchesPrice = car.pricePerDay <= maxPrice;

      return car.isAvailable &&
          matchesQuery &&
          matchesCategory &&
          matchesPrice;
    }).toList();
  }
}
