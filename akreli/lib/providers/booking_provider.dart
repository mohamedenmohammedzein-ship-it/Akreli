import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/booking.dart';
import '../models/car.dart';
import '../services/booking_service.dart';

class BookingProvider extends ChangeNotifier {
  BookingProvider() { _loadBookings(); }

  final BookingService _bookingService = const BookingService();
  List<Booking> _bookings = [];

  List<Booking> get bookings => List.unmodifiable(_bookings);

  Future<Booking> addBooking({required Car car, required DateTime pickupDate, required DateTime returnDate}) async {
    final booking = _bookingService.createBooking(car: car, pickupDate: pickupDate, returnDate: returnDate);
    _bookings.add(booking);
    notifyListeners();
    await _saveBookings();
    return booking;
  }

  Future<void> cancelBooking(String id) async {
    _bookings.removeWhere((b) => b.id == id);
    notifyListeners();
    await _saveBookings();
  }

  Future<void> _saveBookings() async {
    final prefs = await SharedPreferences.getInstance();
    final data = _bookings.map((b) => {
      'id': b.id, 'pickupDate': b.pickupDate.toIso8601String(),
      'returnDate': b.returnDate.toIso8601String(), 'status': b.status.name,
      'carId': b.car.id, 'carName': b.car.name, 'carBrand': b.car.brand,
      'carCategory': b.car.category.name, 'carLocation': b.car.location,
      'carPricePerDay': b.car.pricePerDay, 'carRating': b.car.rating,
      'carReviewCount': b.car.reviewCount, 'carSeats': b.car.seats,
      'carTransmission': b.car.transmission, 'carFuelType': b.car.fuelType,
      'carImageUrl': b.car.imageUrl, 'carIsAvailable': b.car.isAvailable,
      'carFeatures': b.car.features,
    }).toList();
    await prefs.setString('bookings', jsonEncode(data));
  }

  Future<void> _loadBookings() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('bookings');
      if (raw == null) return;
      final list = jsonDecode(raw) as List;
      _bookings = list.map((item) {
        final m = item as Map<String, dynamic>;
        final car = Car(
          id: m['carId'], name: m['carName'], brand: m['carBrand'],
          category: CarCategory.values.firstWhere((c) => c.name == m['carCategory']),
          location: m['carLocation'], pricePerDay: m['carPricePerDay'],
          rating: (m['carRating'] as num).toDouble(), reviewCount: m['carReviewCount'],
          seats: m['carSeats'], transmission: m['carTransmission'],
          fuelType: m['carFuelType'], imageUrl: m['carImageUrl'],
          isAvailable: m['carIsAvailable'], features: List<String>.from(m['carFeatures']),
        );
        return Booking(
          id: m['id'], car: car,
          pickupDate: DateTime.parse(m['pickupDate']),
          returnDate: DateTime.parse(m['returnDate']),
          status: BookingStatus.values.firstWhere((s) => s.name == m['status']),
        );
      }).toList();
      notifyListeners();
    } catch (_) { _bookings = []; }
  }
}