import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';

class FirebaseConstant {
  static const String webVapidKey =
      "BG458mWDdDfw8B1DO-KtdoOHQup8W-oeItaO0PRYK03y5V3L2cnNJKjYOr1s1bMa4I5b_eG5t4JEVgT3fpu_uMg";

  static const String webRecaptchaSiteKey = "xxx";

  static FirebaseOptions getFirebaseWebOptions() {
    return const FirebaseOptions(
      apiKey: "AIzaSyDtMnUu7Vb9Qu5rZPujO4seXrwGfEK9LIs",
      authDomain: "kernel-camp.firebaseapp.com",
      projectId: "kernel-camp",
      storageBucket: "kernel-camp.appspot.com",
      messagingSenderId: "636486050786",
      appId: "1:636486050786:web:1d61aa95db1ec318b04fbb",
      measurementId: "G-LL3ZN8DXQM",
    );
  }

  static Future<String> getId() async {
    try {
      return await FirebaseInstallations.instance.getId();
    } on Exception catch (e) {
      if (kDebugMode) {
        print('Unknown exception: $e');
      }
    } catch (e) {
      if (kDebugMode) {
        print("Failed to fetch remote config: $e");
      }
    }
    return GetIt.instance.get<SessionPref>().getDeviceId();
  }
}
