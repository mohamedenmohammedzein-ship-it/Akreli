import '../models/car.dart';

class CarService {
  const CarService();

  List<Car> getAvailableCars() {
    return const [
      Car(
        id: '1',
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
        imageUrl: 'assets/images/toyota_corolla_cross.jpg',
        isAvailable: true,
        features: ['Climatisation', 'Bluetooth', 'Caméra recul'],
      ),
      Car(
        id: '2',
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
        imageUrl: 'assets/images/tesla_model_3.jpg',
        isAvailable: true,
        features: ['Autopilot', 'GPS', 'Recharge incluse'],
      ),
      Car(
        id: '3',
        name: 'i10',
        brand: 'Hyundai',
        category: CarCategory.economy,
        location: 'Aéroport Oumtounsy',
        pricePerDay: 850,
        rating: 4.5,
        reviewCount: 198,
        seats: 5,
        transmission: 'Manuelle',
        fuelType: 'Essence',
        imageUrl: 'assets/images/hyundai_i10.jpg',
        isAvailable: true,
        features: ['Économique', 'USB', 'Faible consommation'],
      ),
      Car(
        id: '4',
        name: 'Sportage',
        brand: 'Kia',
        category: CarCategory.suv,
        location: 'Ksar',
        pricePerDay: 2100,
        rating: 4.7,
        reviewCount: 76,
        seats: 5,
        transmission: 'Automatique',
        fuelType: 'Essence',
        imageUrl: 'assets/images/kia_sportage.jpg',
        isAvailable: true,
        features: ['SUV compact', 'Climatisation', 'Bluetooth', 'GPS'],
      ),
      Car(
        id: '5',
        name: 'C200',
        brand: 'Mercedes',
        category: CarCategory.premium,
        location: 'Tevragh Zeina',
        pricePerDay: 4200,
        rating: 4.9,
        reviewCount: 47,
        seats: 5,
        transmission: 'Automatique',
        fuelType: 'Essence',
        imageUrl: 'assets/images/mercedes_c200.jpg',
        isAvailable: true,
        features: ['Cuir', 'Toit ouvrant', 'GPS', 'Sièges chauffants'],
      ),
      Car(
        id: '6',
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
        imageUrl: 'assets/images/toyota_hilux.jpg',
        isAvailable: true,
        features: ['4x4', 'Tout-terrain', 'Robuste', 'Benne cargo'],
      ),
      Car(
        id: '7',
        name: 'Patrol',
        brand: 'Nissan',
        category: CarCategory.suv,
        location: 'Nouakchott Centre',
        pricePerDay: 3500,
        rating: 4.8,
        reviewCount: 64,
        seats: 7,
        transmission: 'Automatique',
        fuelType: 'Diesel',
        imageUrl: 'assets/images/nissan_patrol.jpg',
        isAvailable: true,
        features: ['7 places', '4x4', 'Climatisation', 'GPS'],
      ),
      Car(
        id: '8',
        name: 'Staria',
        brand: 'Hyundai',
        category: CarCategory.suv,
        location: 'Tevragh Zeina',
        pricePerDay: 3000,
        rating: 4.6,
        reviewCount: 38,
        seats: 9,
        transmission: 'Automatique',
        fuelType: 'Diesel',
        imageUrl: 'assets/images/hyundai_staria.jpg',
        isAvailable: false,
        features: ['9 places', 'Famille', 'Climatisation', 'Espace bagages'],
      ),
      Car(
        id: '9',
        name: 'Land Cruiser',
        brand: 'Toyota',
        category: CarCategory.premium,
        location: 'Aéroport Oumtounsy',
        pricePerDay: 5500,
        rating: 4.9,
        reviewCount: 41,
        seats: 7,
        transmission: 'Automatique',
        fuelType: 'Diesel',
        imageUrl: 'assets/images/toyota_land_cruiser.jpg',
        isAvailable: true,
        features: ['4x4', 'Luxe', 'Tout-terrain', 'GPS premium'],
      ),
      Car(
        id: '10',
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
        imageUrl: 'assets/images/bmw_x5.jpg',
        isAvailable: true,
        features: ['Prestige', 'Toit panoramique', 'Son Harman Kardon'],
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
