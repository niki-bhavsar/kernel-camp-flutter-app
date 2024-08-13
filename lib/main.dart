import 'package:flutter/material.dart';
import 'package:kernel_camp/app/app.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

void main() async {

  await App().preLaunchSetup();

  usePathUrlStrategy();

  runApp(const LocalizationApp(
    child: KernelCampApp(),
  ));
}
