import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kernel_camp/screens/authentication_journey/login/login_screen.dart';
import 'package:kernel_camp/screens/splash_journey/splash/splash_screen.dart';

enum AppRoute {
  initialRoute(route: "/"),
  splash(route: "splash"),
  login(route: "login");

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
          builder: (BuildContext context, GoRouterState state) {
            return const SplashScreen();
          },
          routes: _routes),
    ],
  );

  static final _routes = <RouteBase>[
    GoRoute(
      path: AppRoute.splash.route,
      builder: (BuildContext context, GoRouterState state) {
        return const SplashScreen();
      },
    ),
    GoRoute(
      path: AppRoute.login.route,
      builder: (BuildContext context, GoRouterState state) {
        return const LoginScreen();
      },
    ),
  ];
}

extension AppRoutesExtension on BuildContext {

  void navigate(AppRoute route){
    go("/${route.route}");
  }

}