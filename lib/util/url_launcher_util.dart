import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:kernel_camp/app/app_constant.dart';
import 'package:url_launcher/url_launcher.dart';

class UrlLauncherUtil {
  static bool checkIfUrlIsValid(String? url) {
    if (url == null) return false;
    return Uri.parse(url).host.isNotEmpty;
  }

  static Future<void> openUrl(String url) async {
    if (!await launchUrl(Uri.parse(url))) {
      throw Exception('Could not launch $url');
    }
  }

  static Future<void> openStoreUrl() async {
    if (kIsWeb) {
      openUrl(AppConstant.webLink);
    } else if (Platform.isAndroid) {
      openUrl(AppConstant.playStoreLink);
    } else if (Platform.isIOS) {
      openUrl(AppConstant.appStoreLink);
    }
  }
}
