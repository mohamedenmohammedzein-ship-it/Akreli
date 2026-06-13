import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

import '../models/car.dart';

class FirestoreCarService {
  const FirestoreCarService();

  static const _collection = 'cars';

  bool get isSupported {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }

  CollectionReference<Map<String, dynamic>>? get _collectionRef {
    if (!isSupported) return null;
    try {
      return FirebaseFirestore.instance.collection(_collection);
    } catch (_) {
      return null;
    }
  }

  Future<List<Car>> fetchCars() async {
    final collection = _collectionRef;
    if (collection == null) return [];

    try {
      final snapshot = await collection.get();
      final cars = snapshot.docs
          .map((doc) => Car.fromMap(doc.id, doc.data()))
          .toList()
        ..sort(
          (a, b) => '${a.brand} ${a.name}'.compareTo('${b.brand} ${b.name}'),
        );
      return cars;
    } catch (_) {
      return [];
    }
  }

  Stream<List<Car>> watchCars() {
    final collection = _collectionRef;
    if (collection == null) {
      return const Stream.empty();
    }

    try {
      return collection.snapshots().map((snapshot) {
        final cars = snapshot.docs
            .map((doc) => Car.fromMap(doc.id, doc.data()))
            .toList()
          ..sort(
            (a, b) => '${a.brand} ${a.name}'.compareTo('${b.brand} ${b.name}'),
          );
        return cars;
      });
    } catch (_) {
      return const Stream.empty();
    }
  }

  Future<void> upsertCar(Car car) async {
    final collection = _collectionRef;
    if (collection == null) return;

    try {
      await collection.doc(car.id).set(
            {
              ...car.toMap(),
              'updatedAt': FieldValue.serverTimestamp(),
            },
            SetOptions(merge: true),
          );
    } catch (_) {}
  }

  Future<void> seedCars(List<Car> cars) async {
    final collection = _collectionRef;
    if (collection == null || cars.isEmpty) return;

    try {
      final batch = FirebaseFirestore.instance.batch();
      for (final car in cars) {
        batch.set(
          collection.doc(car.id),
          {
            ...car.toMap(),
            'updatedAt': FieldValue.serverTimestamp(),
          },
          SetOptions(merge: true),
        );
      }
      await batch.commit();
    } catch (_) {}
  }
}
