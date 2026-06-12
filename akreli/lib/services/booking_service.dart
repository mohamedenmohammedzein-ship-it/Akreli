import '../models/booking.dart';
import '../models/car.dart';

class BookingService {
  const BookingService();

  Booking createBooking({
    required Car car,
    required DateTime pickupDate,
    required DateTime returnDate,
  }) {
    return Booking(
      id: 'booking-${DateTime.now().millisecondsSinceEpoch}',
      car: car,
      pickupDate: pickupDate,
      returnDate: returnDate,
      status: BookingStatus.confirmed,
    );
  }
}
