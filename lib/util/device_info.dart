import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:logging/logging.dart';

class DeviceInfo {
  static String getPlatform() {
    if (kIsWeb) {
      return "Web";
    } else {
      return Platform.operatingSystem;
    }
  }

  static Future<String> getHardwareInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (kIsWeb) {
      return "Web";
    } else if (Platform.isAndroid) {
      printDeviceInfo();

      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      //Nokia|Nokia 7.1
      return "${androidInfo.brand}|${androidInfo.model}";
    } else if (Platform.isIOS) {
      printDeviceInfo();

      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      //iPhone|iPhone 8 Plus
      return "${iosInfo.model}|${iosInfo.name}";
    }

    return "";
  }

  static Future<String> getSoftwareInfo() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (kIsWeb) {
      return "Web";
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
      Logger.root.info(webBrowserInfo.data);
    } else if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      Logger.root.info(androidInfo.data);
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      Logger.root.info(iosInfo.data);
    }
  }
}
