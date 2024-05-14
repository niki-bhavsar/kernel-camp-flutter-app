import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kernel_camp/screens/authentication_journey/login_page.dart';
import 'package:kernel_camp/screens/dashboard_journey/dashboard_page.dart';
import 'package:kernel_camp/screens/profile_journey/profile_page.dart';
import 'package:kernel_camp/screens/holiday_journey/holiday_page.dart';
import 'package:kernel_camp/screens/splash_journey/splash_page.dart';

enum AppRoute {
  initialRoute(route: "/"),
  splash(route: "splash"),
  login(route: "login"),
  dashboard(route: "dashboard"),
  profile(route: "profile"),
  holiday(route: "holiday");

  final String route;

  const AppRoute({
    required this.route,
  });
}

class AppRouter {
  static final GoRouter appRoutes = GoRouter(
    debugLogDiagnostics: true,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoute.initialRoute.route,
        builder: (context, state) => const SplashPage(),
        routes: _routes,
      ),
    ],
  );

  static final _routes = <RouteBase>[
    GoRoute(
      name: "Login",
      path: AppRoute.login.route,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppRoute.dashboard.route,
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      name: AppRoute.profile.route,
      path: "${AppRoute.profile.route}/:profileId",
      builder: (context, state) => ProfilePage(
        profileId: state.pathParameters["profileId"] ?? "",
      ),
    ),
    GoRoute(
      name: AppRoute.holiday.route,
      path: AppRoute.holiday.route,
      builder: (context, state) => HolidayPage(),
    ),
  ];
}

extension AppRoutesExtension on BuildContext {
  navigate(AppRoute route) {
    go("/${route.route}");
  }

  void navigateAndPush(AppRoute route) {
    push(namedLocation(
      route.name,
    ));
  }

  void navigateAndPush2(AppRoute route, String profileId) {
    push(namedLocation(
      route.name,
      pathParameters: <String, String>{'profileId': profileId},
    ));
  }

  navigateAndReplace(AppRoute route) {
    replace("/${route.route}");
  }
}
