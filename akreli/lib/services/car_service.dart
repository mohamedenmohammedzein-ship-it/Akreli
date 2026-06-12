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
        features: ['Climatisation', 'Bluetooth', 'Caméra recul'],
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
        fuelType: 'Électrique',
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
        location: 'Aéroport Oumtounsy',
        pricePerDay: 950,
        rating: 4.5,
        reviewCount: 201,
        seats: 5,
        transmission: 'Manuelle',
        fuelType: 'Essence',
        imageUrl:
            'https://images.unsplash.com/photo-1541899481282-d53bffe3c35d?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['Économique', 'USB', 'Faible consommation'],
      ),
      Car(
        id: 'c4',
        name: 'GLE 350',
        brand: 'Mercedes',
        category: CarCategory.premium,
        location: 'Tevragh Zeina',
        pricePerDay: 4200,
        rating: 4.9,
        reviewCount: 47,
        seats: 5,
        transmission: 'Automatique',
        fuelType: 'Diesel',
        imageUrl:
            'https://images.unsplash.com/photo-1618843479313-40f8afb4b4d8?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['Cuir', 'Toit ouvrant', 'GPS', 'Massage siège'],
      ),
      Car(
        id: 'c5',
        name: 'RAV4',
        brand: 'Toyota',
        category: CarCategory.suv,
        location: 'Ksar',
        pricePerDay: 2100,
        rating: 4.7,
        reviewCount: 93,
        seats: 7,
        transmission: 'Automatique',
        fuelType: 'Essence',
        imageUrl:
            'https://images.unsplash.com/photo-1581540222194-0def2dda95b8?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['7 places', 'Climatisation', 'Bluetooth', 'USB'],
      ),
      Car(
        id: 'c6',
        name: 'Sandero',
        brand: 'Dacia',
        category: CarCategory.economy,
        location: 'Aéroport Oumtounsy',
        pricePerDay: 800,
        rating: 4.3,
        reviewCount: 318,
        seats: 5,
        transmission: 'Manuelle',
        fuelType: 'Essence',
        imageUrl:
            'https://images.unsplash.com/photo-1502877338535-766e1452684a?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['Économique', 'Fiable', 'Facile à garer'],
      ),
      Car(
        id: 'c7',
        name: 'X5',
        brand: 'BMW',
        category: CarCategory.premium,
        location: 'Nouakchott Centre',
        pricePerDay: 5000,
        rating: 4.8,
        reviewCount: 32,
        seats: 5,
        transmission: 'Automatique',
        fuelType: 'Diesel',
        imageUrl:
            'https://images.unsplash.com/photo-1555215695-3004980ad54e?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['Prestige', 'Toit panoramique', 'Son Harman Kardon'],
      ),
      Car(
        id: 'c8',
        name: 'Leaf',
        brand: 'Nissan',
        category: CarCategory.electric,
        location: 'Ksar',
        pricePerDay: 2400,
        rating: 4.6,
        reviewCount: 61,
        seats: 5,
        transmission: 'Automatique',
        fuelType: 'Électrique',
        imageUrl:
            'https://images.unsplash.com/photo-1593941707882-a5bba14938c7?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['Zéro émission', 'Recharge rapide', 'Silencieux'],
      ),
      Car(
        id: 'c9',
        name: 'Hilux',
        brand: 'Toyota',
        category: CarCategory.suv,
        location: 'Arafat',
        pricePerDay: 2800,
        rating: 4.9,
        reviewCount: 156,
        seats: 5,
        transmission: 'Manuelle',
        fuelType: 'Diesel',
        imageUrl:
            'https://images.unsplash.com/photo-1625231338916-c8b8e5f20e9f?auto=format&fit=crop&w=900&q=80',
        isAvailable: true,
        features: ['4x4', 'Tout-terrain', 'Robuste', 'Cargo'],
      ),
      Car(
        id: 'c10',
        name: 'Polo',
        brand: 'Volkswagen',
        category: CarCategory.economy,
        location: 'Tevragh Zeina',
        pricePerDay: 1100,
        rating: 4.4,
        reviewCount: 142,
        seats: 5,
        transmission: 'Automatique',
        fuelType: 'Essence',
        imageUrl:
            'https://images.unsplash.com/photo-1471444928139-48c5bf5173f8?auto=format&fit=crop&w=900&q=80',
        isAvailable: false,
        features: ['Compact', 'Économique', 'Bluetooth'],
      ),
    ];
  }

  List<String> getLocations() {
    return getAvailableCars()
        .map((car) => car.location)
        .toSet()
        .toList()
      ..sort();
  }

  List<Car> searchCars({
    required String query,
    required CarCategory? category,
    required int maxPrice,
    String? location,
    bool showUnavailable = false,
  }) {
    final normalizedQuery = query.trim().toLowerCase();

    return getAvailableCars().where((car) {
      final matchesQuery = normalizedQuery.isEmpty ||
          car.name.toLowerCase().contains(normalizedQuery) ||
          car.brand.toLowerCase().contains(normalizedQuery) ||
          car.location.toLowerCase().contains(normalizedQuery);
      final matchesCategory = category == null || car.category == category;
      final matchesPrice = car.pricePerDay <= maxPrice;
      final matchesLocation = location == null || car.location == location;
      final matchesAvailability = showUnavailable || car.isAvailable;

      return matchesAvailability &&
          matchesQuery &&
          matchesCategory &&
          matchesPrice &&
          matchesLocation;
    }).toList();
  }
}