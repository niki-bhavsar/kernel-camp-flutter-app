import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/app/app.dart';

void main() async {
  await App().preLaunchSetup();

  runApp(const LocalizationApp(
    child: KernelCampApp(),
  ));
}
