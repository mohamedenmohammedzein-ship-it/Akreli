import 'package:flutter/material.dart';
import '../models/car.dart';
import '../services/car_service.dart';
import '../services/car_api_service.dart';

class CarProvider extends ChangeNotifier {
  CarProvider() { _init(); }

  final CarService _localService = const CarService();
  final CarApiService _apiService = const CarApiService();

  List<Car> _cars = [];
  bool _isLoading = false;

  List<Car> get cars => _cars;
  bool get isLoading => _isLoading;

  Future<void> _init() async {
    _isLoading = true;
    notifyListeners();
    _cars = _localService.getAvailableCars();
    notifyListeners();
    try {
      final apiCars = await _apiService.fetchCars();
      if (apiCars.isNotEmpty) _cars = apiCars;
    } catch (_) {}
    _isLoading = false;
    notifyListeners();
  }

  Future<void> refresh() => _init();

  List<Car> searchCars({required String query, required CarCategory? category, required int maxPrice}) {
    return _localService.searchCars(query: query, category: category, maxPrice: maxPrice);
  }
}