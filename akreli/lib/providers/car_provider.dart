import 'package:flutter/material.dart';
import '../models/car.dart';
import '../services/car_service.dart';
import '../services/car_api_service.dart';

class CarProvider extends ChangeNotifier {
  CarProvider() {
    _init();
  }

  final CarService _localService = const CarService();
  final CarApiService _apiService = const CarApiService();

  List<Car> _cars = [];
  bool _isLoading = false;

  List<Car> get cars => _cars;
  bool get isLoading => _isLoading;

  List<String> get locations => _localService.getLocations();

  Future<void> addCar(Car car) async {
    _cars = [car, ..._cars];
    notifyListeners();
  }

  Future<void> toggleAvailability(String carId) async {
    _cars = _cars.map((car) {
      if (car.id != carId) return car;
      return car.copyWith(isAvailable: !car.isAvailable);
    }).toList();
    notifyListeners();
  }

  Future<void> _init() async {
    _isLoading = true;
    notifyListeners();
    _cars = _localService.getAvailableCars();
    _isLoading = false;
    notifyListeners();
    try {
      final apiCars = await _apiService.fetchCars();
      if (apiCars.isNotEmpty) {
        _cars = apiCars;
        notifyListeners();
      }
    } catch (_) {}
  }

  Future<void> refresh() => _init();

  List<Car> searchCars({
    required String query,
    required CarCategory? category,
    required int maxPrice,
    String? location,
    bool showUnavailable = false,
  }) {
    final normalizedQuery = query.trim().toLowerCase();

    return _cars.where((car) {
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