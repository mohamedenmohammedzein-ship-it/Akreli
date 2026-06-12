import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/booking.dart';
import '../models/car.dart';

class DatabaseService {
  DatabaseService._();

  static final DatabaseService instance = DatabaseService._();

  static const _databaseName = 'akreli.db';
  static const _databaseVersion = 2;
  static const _bookingsTable = 'bookings';

  Database? _database;

  Future<Database> get database async {
    final existingDatabase = _database;
    if (existingDatabase != null) return existingDatabase;

    final databasePath = await getDatabasesPath();
    final path = p.join(databasePath, _databaseName);

    _database = await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: (db, version) async {
        await _createTables(db);
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await _addColumn(db, 'paymentMethod TEXT NOT NULL DEFAULT "Bankili"');
          await _addColumn(db, 'paymentStatus TEXT NOT NULL DEFAULT "pending"');
          await _addColumn(db, 'remoteId TEXT');
          await _addColumn(db, 'receiptNumber TEXT');
          await _addColumn(db, 'reminderDate TEXT');
          await _addColumn(db, 'syncedAt TEXT');
        }
      },
    );

    return _database!;
  }

  Future<List<Booking>> getBookings() async {
    final db = await database;
    final rows = await db.query(
      _bookingsTable,
      orderBy: 'pickupDate DESC',
    );

    return rows.map(_bookingFromRow).toList();
  }

  Future<void> insertBooking(Booking booking) async {
    final db = await database;
    await db.insert(
      _bookingsTable,
      _bookingToRow(booking),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateBooking(Booking booking) async {
    final db = await database;
    await db.update(
      _bookingsTable,
      _bookingToRow(booking),
      where: 'id = ?',
      whereArgs: [booking.id],
    );
  }

  Future<void> updateBookingStatus(String id, BookingStatus status) async {
    final bookings = await getBookings();
    final booking = bookings.firstWhere((booking) => booking.id == id);
    await updateBooking(booking.copyWith(status: status));
  }

  Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE $_bookingsTable (
        id TEXT PRIMARY KEY,
        pickupDate TEXT NOT NULL,
        returnDate TEXT NOT NULL,
        status TEXT NOT NULL,
        paymentMethod TEXT NOT NULL,
        paymentStatus TEXT NOT NULL,
        remoteId TEXT,
        receiptNumber TEXT,
        reminderDate TEXT,
        syncedAt TEXT,
        carId TEXT NOT NULL,
        carName TEXT NOT NULL,
        carBrand TEXT NOT NULL,
        carCategory TEXT NOT NULL,
        carLocation TEXT NOT NULL,
        carPricePerDay INTEGER NOT NULL,
        carRating REAL NOT NULL,
        carReviewCount INTEGER NOT NULL,
        carSeats INTEGER NOT NULL,
        carTransmission TEXT NOT NULL,
        carFuelType TEXT NOT NULL,
        carImageUrl TEXT NOT NULL,
        carIsAvailable INTEGER NOT NULL,
        carFeatures TEXT NOT NULL
      )
    ''');
  }

  Future<void> _addColumn(Database db, String definition) async {
    await db.execute('ALTER TABLE $_bookingsTable ADD COLUMN $definition');
  }

  Map<String, Object?> _bookingToRow(Booking booking) {
    return {
      'id': booking.id,
      'pickupDate': booking.pickupDate.toIso8601String(),
      'returnDate': booking.returnDate.toIso8601String(),
      'status': booking.status.name,
      'paymentMethod': booking.paymentMethod,
      'paymentStatus': booking.paymentStatus.name,
      'remoteId': booking.remoteId,
      'receiptNumber': booking.receiptNumber,
      'reminderDate': booking.reminderDate?.toIso8601String(),
      'syncedAt': booking.syncedAt?.toIso8601String(),
      'carId': booking.car.id,
      'carName': booking.car.name,
      'carBrand': booking.car.brand,
      'carCategory': booking.car.category.name,
      'carLocation': booking.car.location,
      'carPricePerDay': booking.car.pricePerDay,
      'carRating': booking.car.rating,
      'carReviewCount': booking.car.reviewCount,
      'carSeats': booking.car.seats,
      'carTransmission': booking.car.transmission,
      'carFuelType': booking.car.fuelType,
      'carImageUrl': booking.car.imageUrl,
      'carIsAvailable': booking.car.isAvailable ? 1 : 0,
      'carFeatures': booking.car.features.join('|'),
    };
  }

  Booking _bookingFromRow(Map<String, Object?> row) {
    final car = Car(
      id: row['carId']! as String,
      name: row['carName']! as String,
      brand: row['carBrand']! as String,
      category: CarCategory.values.firstWhere(
        (category) => category.name == row['carCategory'],
      ),
      location: row['carLocation']! as String,
      pricePerDay: row['carPricePerDay']! as int,
      rating: (row['carRating']! as num).toDouble(),
      reviewCount: row['carReviewCount']! as int,
      seats: row['carSeats']! as int,
      transmission: row['carTransmission']! as String,
      fuelType: row['carFuelType']! as String,
      imageUrl: row['carImageUrl']! as String,
      isAvailable: row['carIsAvailable'] == 1,
      features: (row['carFeatures']! as String)
          .split('|')
          .where((feature) => feature.isNotEmpty)
          .toList(),
    );

    return Booking(
      id: row['id']! as String,
      car: car,
      pickupDate: DateTime.parse(row['pickupDate']! as String),
      returnDate: DateTime.parse(row['returnDate']! as String),
      status: BookingStatus.values.firstWhere(
        (status) => status.name == row['status'],
      ),
      paymentMethod: row['paymentMethod'] as String? ?? 'Bankili',
      paymentStatus: PaymentStatus.values.firstWhere(
        (status) => status.name == (row['paymentStatus'] ?? 'pending'),
      ),
      remoteId: row['remoteId'] as String?,
      receiptNumber: row['receiptNumber'] as String?,
      reminderDate: row['reminderDate'] == null
          ? null
          : DateTime.parse(row['reminderDate']! as String),
      syncedAt: row['syncedAt'] == null
          ? null
          : DateTime.parse(row['syncedAt']! as String),
    );
  }
}
