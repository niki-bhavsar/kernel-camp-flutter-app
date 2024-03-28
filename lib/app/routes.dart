import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kernel_camp/screens/authentication_journey/login_page.dart';
import 'package:kernel_camp/screens/dashboard_journey/dashboard_page.dart';
import 'package:kernel_camp/screens/splash_journey/splash_page.dart';

enum AppRoute {
  initialRoute(route: "/"),
  splash(route: "splash"),
  login(route: "login"),
  dashboard(route: "dashboard");

  final String route;

  const AppRoute({
    required this.route,
  });
}

class AppRouter {
  /// The route configuration.
  static final GoRouter appRoutes = GoRouter(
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
      path: AppRoute.login.route,
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: AppRoute.dashboard.route,
      builder: (context, state) => const DashboardPage(),
    ),
  ];
}

extension AppRoutesExtension on BuildContext {
  void navigate(AppRoute route) {
    go("/${route.route}");
  }

  void navigateAndReplace(AppRoute route) {
    replace("/${route.route}");
  }
}
