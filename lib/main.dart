import 'package:flutter/material.dart';

import 'app/app_setup.dart';
import 'app/kernel_camp_app.dart';

void main() async {
  await AppSetup.start();

  runApp(const LocalizationApp(
    child: KernelCampApp(),
  ));
}
