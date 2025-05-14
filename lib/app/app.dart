import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/service/contact_hive.dart';
import 'package:kernel_camp/di/di_modules.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/firebase/app_check.dart';
import 'package:kernel_camp/firebase/crashlytics.dart';
import 'package:kernel_camp/firebase/firebase_constant.dart';
import 'package:kernel_camp/firebase/performance.dart';
import 'package:kernel_camp/firebase/remote_config.dart';
import 'package:kernel_camp/theme/theme.dart';
import 'package:logging/logging.dart';
import 'package:path_provider/path_provider.dart';
import 'package:window_manager/window_manager.dart';

class KernelCampApp extends StatelessWidget {
  const KernelCampApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: AppRouter.appRoutes,
      title: 'Kernel Camp',
      debugShowCheckedModeBanner: false,
      localizationsDelegates: context.localizationDelegates,
      supportedLocales: context.supportedLocales,
      locale: context.locale,
      theme: AppTheme.theme,
      darkTheme: AppTheme.darkTheme,
    );
  }
}

class LocalizationApp extends StatelessWidget {
  final Widget child;

  const LocalizationApp({required this.child, super.key});

  @override
  Widget build(BuildContext context) {
    const Locale locale = Locale('en');
    return EasyLocalization(
      supportedLocales: const [locale],
      fallbackLocale: locale,
      path: 'assets/translations',
      useOnlyLangCode: true,
      child: child,
    );
  }
}

class App {
  GetIt getIt = GetIt.instance;

  Future preLaunchSetup() async {
    WidgetsFlutterBinding.ensureInitialized();

    await _setupMacWindow();

    await EasyLocalization.ensureInitialized();

    await _setupHive();

    _setOrientations();

    _setupLogging();

    await registerGetItModules();

    await _setupFirebase();
  }

  postLaunchSetup() async {}

  _setupMacWindow() async {
    if (kIsWeb || !Platform.isMacOS) return;

    await windowManager.ensureInitialized();
    WindowOptions windowOptions = WindowOptions(
      size: Size(1440, 1080),
      center: true,
      backgroundColor: Colors.transparent,
    );

    windowManager.waitUntilReadyToShow(windowOptions, () async {
      await windowManager.show();
      await windowManager.focus();
    });
  }

  // Set portrait mode only
  _setOrientations() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
  }

  // Set logging for debug mode
  _setupLogging() {
    Logger.root.level = kDebugMode ? Level.ALL : Level.WARNING;
    Logger.root.onRecord.listen((record) {
      if (kDebugMode) {
        print('${record.loggerName} ${record.level.name}:'
            ' ${record.time}: ${record.message}');
      }
    });
  }

  /// Setup Firebase and Crashlytics
  /// Ref: https://github.com/firebase/flutterfire?tab=readme-ov-file#stable-plugins
  _setupFirebase() async {
    if (kIsWeb) {
      // for web
      await Firebase.initializeApp(options: FirebaseConstant.getFirebaseWebOptions());
      await Performance.instance.setPerformanceCollectionEnabled();
    } else if (Platform.isAndroid || Platform.isIOS) {
      // for android, ios
      await Firebase.initializeApp();
      await Crashlytics.instance.setCrashlyticsCollectionEnabled();
      await Performance.instance.setPerformanceCollectionEnabled();
      await AppCheck.instance.activate();
    } else if (Platform.isMacOS) {
      // for macos
      await Firebase.initializeApp();
      await Crashlytics.instance.setCrashlyticsCollectionEnabled();
      await AppCheck.instance.activate();
    }

    // Common for all platforms
    await Analytics.instance.setAnalyticsCollectionEnabled();
    await RemoteConfig.instance.fetchAndStoreRemoteConfigValues();
  }

  /// Setup Hive
  /// Ref: https://github.com/isar/hive/issues/1044
  _setupHive() async {
    if (kIsWeb) {
      await Hive.initFlutter();
    } else {
      await Hive.initFlutter((await getApplicationSupportDirectory()).path);
    }
    ContactHive.instance.open();
  }
}
