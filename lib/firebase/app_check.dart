import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';
import 'package:logging/logging.dart';

class AppCheck {
  static AppCheck? _instance;

  AppCheck._();

  static AppCheck get instance => _instance ??= AppCheck._();

  activate() async {
    try {
      // Set default values
      await FirebaseAppCheck.instance.activate(
        androidProvider: _androidProvider(),
        appleProvider: _appleProvider(),
      );

      Logger.root.info("Firebase AppCheck enabled");
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Unknown exception: $e');
      }
    } catch (e) {
      if (kDebugMode) {
        print("Failed to fetch remote config: $e");
      }
    }
  }

  AndroidProvider _androidProvider() {
    return kDebugMode ? AndroidProvider.debug : AndroidProvider.playIntegrity;
  }

  AppleProvider _appleProvider() {
    return kDebugMode ? AppleProvider.debug : AppleProvider.appAttestWithDeviceCheckFallback;
  }
}
