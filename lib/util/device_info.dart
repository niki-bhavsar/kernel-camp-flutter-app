import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:logging/logging.dart';

class DeviceInfo {
  static Future<String> getId() async {
    if (kIsWeb) {
      return GetIt.instance.get<SessionPref>().getDeviceId();
    }
    return FirebaseInstallations.instance.getId();
  }

  static String getPlatform() {
    if (kIsWeb) {
      return "web";
    } else {
      return Platform.operatingSystem;
    }
  }

  static Future<String> getHardwareInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (kIsWeb) {
      WebBrowserInfo webBrowserInfo = await deviceInfo.webBrowserInfo;
      // MacIntel|BrowserName.chrome
      return "${webBrowserInfo.platform}|${webBrowserInfo.browserName}";
    } else if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      //Nokia|Nokia 7.1
      return "${androidInfo.brand}|${androidInfo.model}";
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      //iPhone|iPhone 8 Plus
      return "${iosInfo.model}|${iosInfo.name}";
    }

    return "";
  }

  static Future<String> getSoftwareInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (kIsWeb) {
      WebBrowserInfo webBrowserInfo = await deviceInfo.webBrowserInfo;
      // MacIntel|BrowserName.chrome
      return webBrowserInfo.appVersion ?? "";
    } else if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      //9+28
      return "${androidInfo.version.release}+${androidInfo.version.sdkInt}";
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      //12.0+12.0
      return "${iosInfo.systemVersion}+${iosInfo.systemVersion}";
    }
    return "";
  }

  static Future printDeviceInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (kIsWeb) {
      WebBrowserInfo webBrowserInfo = await deviceInfo.webBrowserInfo;
      Logger.root.fine(webBrowserInfo.data);
    } else if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      Logger.root.fine(androidInfo.data);
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      Logger.root.fine(iosInfo.data);
    }
  }
}
