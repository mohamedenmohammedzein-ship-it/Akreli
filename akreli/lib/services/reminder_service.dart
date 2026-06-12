import '../models/booking.dart';

class ReminderService {
  const ReminderService();

  List<Booking> dueReminders(List<Booking> bookings, DateTime now) {
    return bookings.where((booking) {
      final reminderDate = booking.reminderDate;
      if (reminderDate == null) return false;
      if (booking.status == BookingStatus.cancelled) return false;
      return !reminderDate.isAfter(now) && booking.pickupDate.isAfter(now);
    }).toList();
  }

  String reminderMessage(Booking booking) {
    return 'Rappel: ${booking.car.brand} ${booking.car.name} le ${booking.pickupDate.day}/${booking.pickupDate.month}/${booking.pickupDate.year}.';
  }
}
