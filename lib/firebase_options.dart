import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) return web;
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDWkIhlkPMgNf3Zo9mXQYagblDbfJp3r5E',
    appId: '1:27746822213:web:f303e55c02df586d1edb2c',
    messagingSenderId: '27746822213',
    projectId: 'my-calendar-app-7f436',
    authDomain: 'my-calendar-app-7f436.firebaseapp.com',
    storageBucket: 'my-calendar-app-7f436.firebasestorage.app',
    measurementId: 'G-9L2VQWJCZC',
  );
}
