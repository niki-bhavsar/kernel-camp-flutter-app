import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:firebase_app_installations/firebase_app_installations.dart';
import 'package:flutter/foundation.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';

class DeviceInfo {
  static Future<String> getId() async {
    if (kIsWeb || defaultTargetPlatform == TargetPlatform.macOS) {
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
    } else if (Platform.isMacOS) {
      MacOsDeviceInfo macosInfo = await deviceInfo.macOsInfo;
      //Mac14,10|Darwin
      return "${macosInfo.model}|${macosInfo.hostName}";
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
    } else if (Platform.isMacOS) {
      MacOsDeviceInfo info = await deviceInfo.macOsInfo;
      //14.7.1|14.7.1
      final version = "${info.majorVersion}.${info.minorVersion}.${info.patchVersion}";
      return "$version|$version";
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
}
