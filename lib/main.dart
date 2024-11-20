import 'package:flutter/material.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';
import 'package:kernel_camp/app/app.dart';

import 'di/bloc_provider.dart';

void main() async {
  await App().preLaunchSetup();

  usePathUrlStrategy();
  GoRouter.optionURLReflectsImperativeAPIs = true;

  runApp(AppBlocProvider(
    child: const LocalizationApp(
      child: KernelCampApp(),
    ),
  ));
}
