import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart';

const kWebRecaptchaSiteKey = '6Lemcn0dAAAAABLkf6aiiHvpGD6x-zF3nOSDU2M8';

class AppCheck {
  static AppCheck? _instance;

  AppCheck._();

  static AppCheck get instance => _instance ??= AppCheck._();

  activate() async {
    // Set default values
    await FirebaseAppCheck.instance.activate(
      androidProvider: kDebugMode ? AndroidProvider.debug : AndroidProvider.playIntegrity,
      appleProvider: kDebugMode ? AppleProvider.debug : AppleProvider.appAttestWithDeviceCheckFallback,
      //webProvider: ReCaptchaV3Provider(kWebRecaptchaSiteKey),
    );
  }

}
