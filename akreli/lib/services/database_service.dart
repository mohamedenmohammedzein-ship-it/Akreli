import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/booking.dart';
import '../models/car.dart';

class DatabaseService {
  DatabaseService._();

  static final DatabaseService instance = DatabaseService._();

  static const _databaseName = 'akreli.db';
  static const _databaseVersion = 4;
  static const _bookingsTable = 'bookings';
  static const _carsTable = 'cars';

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
        if (oldVersion < 3) {
          await _createCarsTable(db);
        }
        if (oldVersion < 4) {
          await db.delete(_carsTable);
        }
      },
    );

    return _database!;
  }

  Future<List<Car>> getCars() async {
    final db = await database;
    final rows = await db.query(
      _carsTable,
      orderBy: 'brand ASC, name ASC',
    );

    return rows.map(_carFromRow).toList();
  }

  Future<void> insertCar(Car car) async {
    final db = await database;
    await db.insert(
      _carsTable,
      _carToRow(car),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> updateCar(Car car) async {
    final db = await database;
    await db.update(
      _carsTable,
      _carToRow(car),
      where: 'id = ?',
      whereArgs: [car.id],
    );
  }

  Future<void> seedCars(List<Car> cars) async {
    final db = await database;
    final batch = db.batch();
    for (final car in cars) {
      batch.insert(
        _carsTable,
        _carToRow(car),
        conflictAlgorithm: ConflictAlgorithm.ignore,
      );
    }
    await batch.commit(noResult: true);
  }

  Future<void> replaceCars(List<Car> cars) async {
    final db = await database;
    final batch = db.batch();
    batch.delete(_carsTable);
    for (final car in cars) {
      batch.insert(
        _carsTable,
        _carToRow(car),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
    await batch.commit(noResult: true);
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
    await _createCarsTable(db);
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

  Future<void> _createCarsTable(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS $_carsTable (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        brand TEXT NOT NULL,
        category TEXT NOT NULL,
        location TEXT NOT NULL,
        pricePerDay INTEGER NOT NULL,
        rating REAL NOT NULL,
        reviewCount INTEGER NOT NULL,
        seats INTEGER NOT NULL,
        transmission TEXT NOT NULL,
        fuelType TEXT NOT NULL,
        imageUrl TEXT NOT NULL,
        isAvailable INTEGER NOT NULL,
        features TEXT NOT NULL
      )
    ''');
  }

  Future<void> _addColumn(Database db, String definition) async {
    await db.execute('ALTER TABLE $_bookingsTable ADD COLUMN $definition');
  }

  Map<String, Object?> _carToRow(Car car) {
    return {
      'id': car.id,
      'name': car.name,
      'brand': car.brand,
      'category': car.category.name,
      'location': car.location,
      'pricePerDay': car.pricePerDay,
      'rating': car.rating,
      'reviewCount': car.reviewCount,
      'seats': car.seats,
      'transmission': car.transmission,
      'fuelType': car.fuelType,
      'imageUrl': car.imageUrl,
      'isAvailable': car.isAvailable ? 1 : 0,
      'features': car.features.join('|'),
    };
  }

  Car _carFromRow(Map<String, Object?> row) {
    return Car(
      id: row['id']! as String,
      name: row['name']! as String,
      brand: row['brand']! as String,
      category: CarCategory.values.firstWhere(
        (category) => category.name == row['category'],
      ),
      location: row['location']! as String,
      pricePerDay: row['pricePerDay']! as int,
      rating: (row['rating']! as num).toDouble(),
      reviewCount: row['reviewCount']! as int,
      seats: row['seats']! as int,
      transmission: row['transmission']! as String,
      fuelType: row['fuelType']! as String,
      imageUrl: row['imageUrl']! as String,
      isAvailable: row['isAvailable'] == 1,
      features: (row['features']! as String)
          .split('|')
          .where((feature) => feature.isNotEmpty)
          .toList(),
    );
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
