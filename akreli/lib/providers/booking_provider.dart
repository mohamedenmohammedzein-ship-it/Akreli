import 'package:flutter/material.dart';

import '../models/booking.dart';
import '../models/car.dart';
import '../services/booking_service.dart';
import '../services/database_service.dart';
import '../services/remote_api_service.dart';
import '../services/reminder_service.dart';

class BookingProvider extends ChangeNotifier {
  BookingProvider() {
    _loadBookings();
  }

  final BookingService _bookingService = const BookingService();
  final DatabaseService _databaseService = DatabaseService.instance;
  final RemoteApiService _remoteApiService = const RemoteApiService();
  final ReminderService _reminderService = const ReminderService();
  List<Booking> _bookings = [];

  List<Booking> get bookings => List.unmodifiable(_bookings);
  List<Booking> get dueReminders =>
      _reminderService.dueReminders(_bookings, DateTime.now());

  Future<Booking> addBooking({
    required Car car,
    required DateTime pickupDate,
    required DateTime returnDate,
    required String paymentMethod,
    required PaymentStatus paymentStatus,
    required String? authToken,
  }) async {
    var booking = _bookingService.createBooking(
      car: car,
      pickupDate: pickupDate,
      returnDate: returnDate,
      paymentMethod: paymentMethod,
      paymentStatus: paymentStatus,
    );
    if (authToken != null) {
      final remoteId = await _remoteApiService.syncBooking(
        token: authToken,
        booking: booking,
      );
      booking = booking.copyWith(
        remoteId: remoteId,
        syncedAt: DateTime.now(),
      );
    }
    _bookings = [booking, ..._bookings];
    notifyListeners();
    await _databaseService.insertBooking(booking);
    return booking;
  }

  Future<void> cancelBooking(String id) async {
    _bookings = _bookings.map((booking) {
      if (booking.id != id) return booking;
      return booking.copyWith(status: BookingStatus.cancelled);
    }).toList();
    notifyListeners();
    await _databaseService.updateBookingStatus(id, BookingStatus.cancelled);
  }

  Future<void> markCompleted(String id) async {
    await _updateStatus(id, BookingStatus.completed);
  }

  Future<void> syncWithRemote(String? authToken) async {
    if (authToken == null) return;

    final syncedBookings = <Booking>[];
    for (final booking in _bookings) {
      final remoteId = await _remoteApiService.syncBooking(
        token: authToken,
        booking: booking,
      );
      final synced = booking.copyWith(
        remoteId: remoteId,
        syncedAt: DateTime.now(),
      );
      syncedBookings.add(synced);
      await _databaseService.updateBooking(synced);
    }

    _bookings = syncedBookings;
    notifyListeners();
  }

  String reminderMessage(Booking booking) {
    return _reminderService.reminderMessage(booking);
  }

  Future<void> _updateStatus(String id, BookingStatus status) async {
    _bookings = _bookings.map((booking) {
      if (booking.id != id) return booking;
      return booking.copyWith(status: status);
    }).toList();
    notifyListeners();
    await _databaseService.updateBookingStatus(id, status);
  }

  Future<void> _loadBookings() async {
    try {
      _bookings = await _databaseService.getBookings();
      notifyListeners();
    } catch (_) {
      _bookings = [];
      notifyListeners();
    }
  }
}
