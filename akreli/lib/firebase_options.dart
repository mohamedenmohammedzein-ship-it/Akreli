import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'Firebase web is not configured. Run: flutterfire configure',
      );
    }

    return switch (defaultTargetPlatform) {
      TargetPlatform.android => android,
      TargetPlatform.iOS => ios,
      TargetPlatform.macOS => ios,
      _ => throw UnsupportedError(
          'Firebase is not configured for $defaultTargetPlatform.',
        ),
    };
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCNQjMy0bFIC0urN4FzhQJ1NE4A2rqn_ew',
    appId: '1:869783892503:android:c6e3fcdd34720b8e25e252',
    messagingSenderId: '869783892503',
    projectId: 'akreli',
    storageBucket: 'akreli.firebasestorage.app',
  );

  // Add iOS/macOS config after registering the app in Firebase Console.
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCNQjMy0bFIC0urN4FzhQJ1NE4A2rqn_ew',
    appId: '1:869783892503:android:c6e3fcdd34720b8e25e252',
    messagingSenderId: '869783892503',
    projectId: 'akreli',
    storageBucket: 'akreli.firebasestorage.app',
    iosBundleId: 'com.example.akreli',
  );
}
