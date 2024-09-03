import 'dart:io';

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    } else if (Platform.isIOS || Platform.isMacOS) {
      return ios;
    } else {
      return android;
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
      apiKey: "AIzaSyDtMnUu7Vb9Qu5rZPujO4seXrwGfEK9LIs",
      authDomain: "kernel-camp.firebaseapp.com",
      projectId: "kernel-camp",
      storageBucket: "kernel-camp.appspot.com",
      messagingSenderId: "636486050786",
      appId: "1:636486050786:web:1d61aa95db1ec318b04fbb",
      measurementId: "G-LL3ZN8DXQM");

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCk8C9m6wb5HJrmmHFVBgAyuCTDbubF4Ts',
    projectId: 'kernel-camp',
    storageBucket: 'kernel-camp.appspot.com',
    messagingSenderId: "",
    appId: "1:636486050786:android:501452cc76e71789b04fbb",
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCiRzNsQ52fYi7R283j8DU0dlWtePcgzVA',
    projectId: 'kernel-camp',
    appId: '1:636486050786:ios:5bf84c2d951c7246b04fbb',
    messagingSenderId: "",
    iosBundleId: 'com.kernelequity.camp',
  );
}
