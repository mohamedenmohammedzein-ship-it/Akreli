import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../widgets/car_image.dart';

class CarImageService {
  const CarImageService();

  bool get isStorageSupported {
    if (kIsWeb) return false;
    return defaultTargetPlatform == TargetPlatform.android ||
        defaultTargetPlatform == TargetPlatform.iOS ||
        defaultTargetPlatform == TargetPlatform.macOS;
  }

  /// Resolves the final [Car.imageUrl] from gallery, URL, or default asset.
  ///
  /// Priority:
  /// 1. Gallery photo → Firebase Storage URL (fallback: local file path)
  /// 2. Custom URL → used as-is
  /// 3. Default bundled asset
  Future<String> resolveImageUrl({
    required String carId,
    String? pickedImagePath,
    String? remoteUrlInput,
  }) async {
    if (pickedImagePath != null) {
      final storageUrl = await uploadToStorage(
        carId: carId,
        localPath: pickedImagePath,
      );
      if (storageUrl != null) return storageUrl;

      return savePickedImageLocally(
        sourcePath: pickedImagePath,
        carId: carId,
      );
    }

    final trimmedUrl = remoteUrlInput?.trim();
    if (trimmedUrl != null && trimmedUrl.isNotEmpty) {
      return trimmedUrl;
    }

    return CarImage.defaultAsset;
  }

  Future<String?> uploadToStorage({
    required String carId,
    required String localPath,
  }) async {
    if (!isStorageSupported) return null;

    try {
      final file = File(localPath);
      if (!file.existsSync()) return null;

      final extension =
          p.extension(localPath).isEmpty ? '.jpg' : p.extension(localPath);
      final ref = FirebaseStorage.instance.ref('cars/$carId$extension');

      await ref.putFile(file);
      return ref.getDownloadURL();
    } catch (_) {
      return null;
    }
  }

  Future<String> savePickedImageLocally({
    required String sourcePath,
    required String carId,
  }) async {
    final imagesDir = await _imagesDirectory();
    final extension =
        p.extension(sourcePath).isEmpty ? '.jpg' : p.extension(sourcePath);
    final destinationPath = p.join(imagesDir.path, '$carId$extension');
    await File(sourcePath).copy(destinationPath);
    return destinationPath;
  }

  Future<Directory> _imagesDirectory() async {
    final appDir = await getApplicationDocumentsDirectory();
    final imagesDir = Directory(p.join(appDir.path, 'car_images'));
    if (!await imagesDir.exists()) {
      await imagesDir.create(recursive: true);
    }
    return imagesDir;
  }
}
