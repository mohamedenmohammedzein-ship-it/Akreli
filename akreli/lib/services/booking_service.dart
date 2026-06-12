import '../models/booking.dart';
import '../models/car.dart';

class BookingService {
  const BookingService();

  Booking createBooking({
    required Car car,
    required DateTime pickupDate,
    required DateTime returnDate,
    required String paymentMethod,
    required PaymentStatus paymentStatus,
  }) {
    final now = DateTime.now();
    return Booking(
      id: 'booking-${now.millisecondsSinceEpoch}',
      car: car,
      pickupDate: pickupDate,
      returnDate: returnDate,
      status: BookingStatus.confirmed,
      paymentMethod: paymentMethod,
      paymentStatus: paymentStatus,
      receiptNumber:
          'AKR-${now.year}${now.month}${now.day}-${now.millisecondsSinceEpoch % 100000}',
      reminderDate: pickupDate.subtract(const Duration(days: 1)),
    );
  }
}
