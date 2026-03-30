import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web not supported yet');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError('iOS not configured yet');
      case TargetPlatform.macOS:
        throw UnsupportedError('macOS not configured yet');
      default:
        throw UnsupportedError('Platform not supported');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBhUFjEQ_WAAnXRI4mhvd0iJOno0THRWIQ',
    appId: '1:385361272469:android:e94f3b5a25a68bb392859c',
    messagingSenderId: '385361272469',
    projectId: 'evermore-55abd',
    storageBucket: 'evermore-55abd.firebasestorage.app',
  );
}