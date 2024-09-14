import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';

class AppCheck {
  static AppCheck? _instance;

  AppCheck._();

  static AppCheck get instance => _instance ??= AppCheck._();

  activate() async {
    // Set default values
    await FirebaseAppCheck.instance.activate(
      androidProvider: _androidProvider(),
      appleProvider: _appleProvider(),
    );
  }

  AndroidProvider _androidProvider() {
    return kDebugMode ? AndroidProvider.debug : AndroidProvider.playIntegrity;
  }

  AppleProvider _appleProvider() {
    return kDebugMode ? AppleProvider.debug : AppleProvider.appAttestWithDeviceCheckFallback;
  }
}
