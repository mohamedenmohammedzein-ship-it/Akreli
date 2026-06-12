import 'car.dart';

enum BookingStatus {
  confirmed,
  pending,
  completed,
}

class Booking {
  const Booking({
    required this.id,
    required this.car,
    required this.pickupDate,
    required this.returnDate,
    required this.status,
  });

  final String id;
  final Car car;
  final DateTime pickupDate;
  final DateTime returnDate;
  final BookingStatus status;

  int get totalDays {
    final days = returnDate.difference(pickupDate).inDays;
    return days <= 0 ? 1 : days;
  }

  int get totalPrice => totalDays * car.pricePerDay;
}
