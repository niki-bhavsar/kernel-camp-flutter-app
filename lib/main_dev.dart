import 'package:flutter/material.dart';
import 'package:kernel_camp/app/app_setup.dart';

import 'app/kernel_camp_app.dart';

void main() async {
  await AppSetup.start();

  runApp(const LocalizationApp(
    child: KernelCampApp(),
  ));
}
