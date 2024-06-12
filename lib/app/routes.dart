import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kernel_camp/screens/authentication_journey/login_page.dart';
import 'package:kernel_camp/screens/dashboard_journey/dashboard_page.dart';
import 'package:kernel_camp/screens/profile_journey/profile_page.dart';
import 'package:kernel_camp/screens/holiday_journey/holiday_page.dart';
import 'package:kernel_camp/screens/splash_journey/splash_page.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker_page.dart';
import 'package:kernel_camp/screens/addtimecard_journey/addtimecard_page.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeofftracker_page.dart';
import 'package:kernel_camp/screens/calendar_journey/calendar_page.dart';


enum AppRoute {
  initialRoute(route: "/"),
  splash(route: "splash"),
  login(route: "login"),
  dashboard(route: "dashboard"),
  profile(route: "profile"),
  holiday(route: "holiday"),
  timeTracker(route: "time_tracker"),
  addTimeCard(route: "add_time_card"),
  timeOffTracker(route: "time_off_tracker"),
  addTimeOff(route: "add_time_off"),
  calendarView(route: "calendarView");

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
    GoRoute(
      name: AppRoute.timeTracker.route,
      path: AppRoute.timeTracker.route,
      builder: (context, state) =>  TimeTrackerPage(),
    ),
    GoRoute(
      name: AppRoute.addTimeCard.route,
      path: AppRoute.addTimeCard.route,
      builder: (context, state) =>  const AddTimeCardPage(),
    ),
    GoRoute(
      name: AppRoute.timeOffTracker.route,
      path: AppRoute.timeOffTracker.route,
      builder: (context, state) =>  TimeOffTrackerPage(),
    ),
    GoRoute(
      name: AppRoute.calendarView.route,
      path: AppRoute.calendarView.route,
      builder: (context, state) =>  const CalendarPage(),
    ),

  ];
}

extension AppRoutesExtension on BuildContext {
  Future<dynamic> navigate(AppRoute route) async{
    return go("/${route.route}");
  }

  Future<dynamic> navigateAndPush(AppRoute route) async {
    return push(namedLocation(
      route.route,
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
