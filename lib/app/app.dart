import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/di.dart';
import 'package:kernel_camp/data/repository/di.dart';
import 'package:kernel_camp/firebase/app_check.dart';
import 'package:kernel_camp/firebase/crashlytics.dart';
import 'package:kernel_camp/firebase/remote_config.dart';
import 'package:kernel_camp/localdatabase/hive_localdb_manager.dart';
import 'package:kernel_camp/theme/theme.dart';
import 'package:logging/logging.dart';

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

    await EasyLocalization.ensureInitialized();

    await dotenv.load(fileName: "env");

    HiveLocaldbManager().configuration();

    _setOrientations();

    _setupLogging();

    _registerGetItModules();

    _setupFirebase();
  }

  postLaunchSetup() async {
    await Future.delayed(const Duration(seconds: 2));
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

  _registerGetItModules() async {
    await registerSharedPrefModules(getIt);
    registerDataModules(getIt);
  }

  /// Setup Firebase and Crashlytics
  _setupFirebase() async {
    if (kIsWeb) {
      await Firebase.initializeApp(
        options: const FirebaseOptions(
          apiKey: "AIzaSyDtMnUu7Vb9Qu5rZPujO4seXrwGfEK9LIs",
          authDomain: "kernel-camp.firebaseapp.com",
          projectId: "kernel-camp",
          storageBucket: "kernel-camp.appspot.com",
          messagingSenderId: "636486050786",
          appId: "1:636486050786:web:1d61aa95db1ec318b04fbb",
          measurementId: "G-LL3ZN8DXQM",
        ),
      );
    } else {
      await Firebase.initializeApp();
      await Crashlytics.instance.setCrashlyticsCollectionEnabled();
      await AppCheck.instance.activate();
    }

    await RemoteConfig.instance.fetchAndStoreRemoteConfigValues();
  }
}
