enum CarCategory {
  economy,
  suv,
  premium,
  electric,
}

class Car {
  const Car({
    required this.id,
    required this.name,
    required this.brand,
    required this.category,
    required this.location,
    required this.pricePerDay,
    required this.rating,
    required this.reviewCount,
    required this.seats,
    required this.transmission,
    required this.fuelType,
    required this.imageUrl,
    required this.isAvailable,
    required this.features,
  });

  final String id;
  final String name;
  final String brand;
  final CarCategory category;
  final String location;
  final int pricePerDay;
  final double rating;
  final int reviewCount;
  final int seats;
  final String transmission;
  final String fuelType;
  final String imageUrl;
  final bool isAvailable;
  final List<String> features;

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'brand': brand,
      'category': category.name,
      'location': location,
      'pricePerDay': pricePerDay,
      'rating': rating,
      'reviewCount': reviewCount,
      'seats': seats,
      'transmission': transmission,
      'fuelType': fuelType,
      'imageUrl': imageUrl,
      'isAvailable': isAvailable,
      'features': features,
    };
  }

  factory Car.fromMap(String id, Map<String, dynamic> data) {
    return Car(
      id: id,
      name: data['name'] as String,
      brand: data['brand'] as String,
      category: CarCategory.values.firstWhere(
        (category) => category.name == data['category'],
      ),
      location: data['location'] as String,
      pricePerDay: (data['pricePerDay'] as num).toInt(),
      rating: (data['rating'] as num).toDouble(),
      reviewCount: (data['reviewCount'] as num).toInt(),
      seats: (data['seats'] as num).toInt(),
      transmission: data['transmission'] as String,
      fuelType: data['fuelType'] as String,
      imageUrl: data['imageUrl'] as String,
      isAvailable: data['isAvailable'] as bool,
      features: (data['features'] as List<dynamic>)
          .map((feature) => feature.toString())
          .toList(),
    );
  }

  Car copyWith({
    String? id,
    String? name,
    String? brand,
    CarCategory? category,
    String? location,
    int? pricePerDay,
    double? rating,
    int? reviewCount,
    int? seats,
    String? transmission,
    String? fuelType,
    String? imageUrl,
    bool? isAvailable,
    List<String>? features,
  }) {
    return Car(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      category: category ?? this.category,
      location: location ?? this.location,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      seats: seats ?? this.seats,
      transmission: transmission ?? this.transmission,
      fuelType: fuelType ?? this.fuelType,
      imageUrl: imageUrl ?? this.imageUrl,
      isAvailable: isAvailable ?? this.isAvailable,
      features: features ?? this.features,
    );
  }
}
