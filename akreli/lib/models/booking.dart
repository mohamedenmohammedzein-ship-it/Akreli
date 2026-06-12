import 'car.dart';

enum BookingStatus {
  confirmed,
  pending,
  cancelled,
  completed,
}

enum PaymentStatus {
  pending,
  paid,
  failed,
}

class Booking {
  const Booking({
    required this.id,
    required this.car,
    required this.pickupDate,
    required this.returnDate,
    required this.status,
    this.paymentMethod = 'Bankili',
    this.paymentStatus = PaymentStatus.pending,
    this.remoteId,
    this.receiptNumber,
    this.reminderDate,
    this.syncedAt,
  });

  final String id;
  final Car car;
  final DateTime pickupDate;
  final DateTime returnDate;
  final BookingStatus status;
  final String paymentMethod;
  final PaymentStatus paymentStatus;
  final String? remoteId;
  final String? receiptNumber;
  final DateTime? reminderDate;
  final DateTime? syncedAt;

  int get totalDays {
    final days = returnDate.difference(pickupDate).inDays;
    return days <= 0 ? 1 : days;
  }

  int get totalPrice => totalDays * car.pricePerDay;

  bool get isSynced => remoteId != null && syncedAt != null;

  Booking copyWith({
    BookingStatus? status,
    String? paymentMethod,
    PaymentStatus? paymentStatus,
    String? remoteId,
    String? receiptNumber,
    DateTime? reminderDate,
    DateTime? syncedAt,
  }) {
    return Booking(
      id: id,
      car: car,
      pickupDate: pickupDate,
      returnDate: returnDate,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      paymentStatus: paymentStatus ?? this.paymentStatus,
      remoteId: remoteId ?? this.remoteId,
      receiptNumber: receiptNumber ?? this.receiptNumber,
      reminderDate: reminderDate ?? this.reminderDate,
      syncedAt: syncedAt ?? this.syncedAt,
    );
  }
}
