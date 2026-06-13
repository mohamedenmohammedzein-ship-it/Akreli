import 'dart:async';

import 'package:flutter/material.dart';

import '../models/car.dart';
import '../services/car_service.dart';
import '../services/database_service.dart';
import '../services/firestore_car_service.dart';

class CarProvider extends ChangeNotifier {
  CarProvider({
    CarService localService = const CarService(),
    FirestoreCarService firestoreService = const FirestoreCarService(),
    DatabaseService? databaseService,
  })  : _localService = localService,
        _firestoreService = firestoreService,
        _databaseService = databaseService ?? DatabaseService.instance {
    _init();
  }

  final CarService _localService;
  final FirestoreCarService _firestoreService;
  final DatabaseService _databaseService;

  List<Car> _cars = [];
  bool _isLoading = false;
  StreamSubscription<List<Car>>? _carsSubscription;

  List<Car> get cars => _cars;
  bool get isLoading => _isLoading;
  bool get usesFirestore => _firestoreService.isSupported;

  List<String> get locations {
    return _cars.map((car) => car.location).toSet().toList()..sort();
  }

  @override
  void dispose() {
    _carsSubscription?.cancel();
    super.dispose();
  }

  Future<void> addCar(Car car) async {
    _cars = [car, ..._cars];
    notifyListeners();
    await _databaseService.insertCar(car);
    await _firestoreService.upsertCar(car);
  }

  Future<void> toggleAvailability(String carId) async {
    Car? updatedCar;
    _cars = _cars.map((car) {
      if (car.id != carId) return car;
      updatedCar = car.copyWith(isAvailable: !car.isAvailable);
      return updatedCar!;
    }).toList();
    notifyListeners();
    if (updatedCar != null) {
      await _databaseService.updateCar(updatedCar!);
      await _firestoreService.upsertCar(updatedCar!);
    }
  }

  Future<void> _init() async {
    _isLoading = true;
    notifyListeners();

    try {
      var cars = await _databaseService.getCars();
      if (cars.isEmpty) {
        cars = List.from(_localService.getAvailableCars());
        await _databaseService.seedCars(cars);
      }
      _cars = cars;
    } catch (_) {
      _cars = List.from(_localService.getAvailableCars());
    }

    _isLoading = false;
    notifyListeners();

    await _syncWithFirestore();
    _listenToFirestore();
  }

  Future<void> refresh() => _init();

  Future<void> _syncWithFirestore() async {
    if (!_firestoreService.isSupported) return;

    try {
      final remoteCars = await _firestoreService.fetchCars();
      if (remoteCars.isEmpty) {
        await _firestoreService.seedCars(_cars);
        return;
      }

      _cars = remoteCars;
      notifyListeners();
      await _databaseService.replaceCars(remoteCars);
    } catch (_) {}
  }

  void _listenToFirestore() {
    _carsSubscription?.cancel();
    if (!_firestoreService.isSupported) return;

    _carsSubscription = _firestoreService.watchCars().listen(
      (cars) async {
        if (cars.isEmpty) return;
        _cars = cars;
        notifyListeners();
        await _databaseService.replaceCars(cars);
      },
    );
  }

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
