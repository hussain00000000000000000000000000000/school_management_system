// lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return web;
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCFqa27T02vKpuLGBbCANkct_3jXSYihLc',
    appId: '1:386663986188:web:ab5d554fc552c57594aa29',
    messagingSenderId: '386663986188',
    projectId: 'hussain-4f11a',
    authDomain: 'hussain-4f11a.firebaseapp.com',
    storageBucket: 'hussain-4f11a.appspot.com',
  );
}
