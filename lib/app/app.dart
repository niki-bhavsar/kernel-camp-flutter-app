import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/di.dart';
import 'package:kernel_camp/data/repository/di.dart';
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

    await Firebase.initializeApp();
  }

  postLaunchSetup() async {
    _setupFirebase();
    await Future.delayed(const Duration(seconds: 2));
    await fetchAndStoreRemoteConfigValues();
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
  _setupFirebase() async {
    try {
      _getToken();
    } catch (e) {
      rethrow; // Optionally, rethrow to stop execution
    }
    if (kReleaseMode) {
      // Set Crashlytics to report uncaught errors in release mode only.
      FlutterError.onError =
          FirebaseCrashlytics.instance.recordFlutterFatalError;
    } else {
      // In non-release modes, print errors to the console
      FlutterError.onError = (FlutterErrorDetails details) {
        FlutterError.dumpErrorToConsole(details);
      };
    }
  }

  _getToken() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    // Request permission on iOS
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      String? token = await messaging.getToken();
      if (kDebugMode) {
        print("FCM Token ***: $token");
      }
    }
  }

  _registerGetItModules() async {
    await registerSharedPrefModules(getIt);
    registerDataModules(getIt);
  }

  Future<void> fetchAndStoreRemoteConfigValues() async {
    final remoteConfig = FirebaseRemoteConfig.instance;
    // Set default values
    await remoteConfig.setDefaults({
      'api_base_url': 'https://kerneltracker.kernelequity.com/index.php/',
      'auth_credential': 'a2VybmVsdHJhY2tlcjprZXJuZWx0cmFja2VyQDA4MTY=',
    });

    // Fetch and activate the remote config values
    try {
      await remoteConfig.fetchAndActivate();
    } catch (e) {
      if (kDebugMode) {
        print("Failed to fetch remote config");
      }
    }

    // Access remote config values
    final apiBaseUrl = remoteConfig.getString('api_base_url');
    final authCredential = remoteConfig.getString('auth_credential');

    // Store the values in the environment
    dotenv.env['base_api_url'] = apiBaseUrl;
    dotenv.env['auth_credential'] = authCredential;
  }
}
