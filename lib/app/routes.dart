import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:kernel_camp/screens/album/list/album_screen.dart';
import 'package:kernel_camp/screens/article/list/article_screen.dart';
import 'package:kernel_camp/screens/calendar/calendar_screen.dart';
import 'package:kernel_camp/screens/company_policy/company_policy_page.dart';
import 'package:kernel_camp/screens/employee/search/employee_search_page.dart';
import 'package:kernel_camp/screens/employee_of_the_month/employee_of_the_month_page.dart';
import 'package:kernel_camp/screens/holiday/holiday_page.dart';
import 'package:kernel_camp/screens/home_menu/home_menu_screen.dart';
import 'package:kernel_camp/screens/kernel_bookmark/kernel_bookmark_page.dart';
import 'package:kernel_camp/screens/login/login_screen.dart';
import 'package:kernel_camp/screens/notification/notification_page.dart';
import 'package:kernel_camp/screens/profile/change_password/change_password_page.dart';
import 'package:kernel_camp/screens/profile/linked_devices/linked_devices_page.dart';
import 'package:kernel_camp/screens/profile/manage_profile/manage_profile_page.dart';
import 'package:kernel_camp/screens/profile/manage_skills/manage_user_skills_page.dart';
import 'package:kernel_camp/screens/profile/personal_preference/manage_personal_preference_page.dart';
import 'package:kernel_camp/screens/profile/profile_edit/profile_edit_page.dart';
import 'package:kernel_camp/screens/profile/user_profile/profile_page.dart';
import 'package:kernel_camp/screens/splash/splash_screen.dart';
import 'package:kernel_camp/screens/time_off_request/list/timeoffrequest_page.dart';
import 'package:kernel_camp/screens/time_off_tracker/list/timeofftracker_page.dart';
import 'package:kernel_camp/screens/time_tracker/list/time_tracker_page.dart';

enum AppRoute {
  initialRoute(route: "/"),
  login(route: "/login"),
  dashboard(route: "/dashboard"),
  profile(route: "profile"),
  editProfile(route: "profile-edit"),
  holiday(route: "holiday"),
  timeTracker(route: "time-card"),
  timeOffTracker(route: "time-off"),
  timeOffRequest(route: "time-off/request"),
  timeOffRequestDetails(route: "time-off/request/details"),
  calendar(route: "calendar"),
  notification(route: "notification"),
  manageProfile(route: "manage-profile"),
  changePassword(route: "change-password"),
  albums(route: "albums"),
  manageUserSkills(route: "skills"),
  linkedDevices(route: "linked-devices"),
  managePersonalPreference(route: "personal-preference"),
  searchEmployee(route: "search-employee"),
  kernelBookmark(route: "kernel-bookmark"),
  companyPolicy(route: "company-policy"),
  articles(route: "articles"),
  employeeOfTheMonth(route: "employee_of_the_month");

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
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        name: "Login",
        path: AppRoute.login.route,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        name: "Dashboard",
        path: AppRoute.dashboard.route,
        builder: (context, state) => const HomeMenuScreen(),
        routes: _routes,
      ),
    ],
  );

  static final _routes = <RouteBase>[
    GoRoute(
      name: AppRoute.profile.route,
      path: "${AppRoute.profile.route}/:profileId",
      builder: (context, state) => ProfilePage(
        profileId: state.pathParameters["profileId"] ?? "",
      ),
    ),
    GoRoute(
      name: AppRoute.editProfile.route,
      path: AppRoute.editProfile.route,
      builder: (context, state) => const ProfileEditPage(),
    ),
    GoRoute(
      name: AppRoute.holiday.route,
      path: AppRoute.holiday.route,
      builder: (context, state) => HolidayPage(),
    ),
    GoRoute(
      name: AppRoute.timeTracker.route,
      path: AppRoute.timeTracker.route,
      builder: (context, state) => const TimeTrackerPage(),
    ),
    GoRoute(
      name: AppRoute.timeOffTracker.route,
      path: AppRoute.timeOffTracker.route,
      builder: (context, state) => TimeOffTrackerPage(),
    ),
    GoRoute(
      name: AppRoute.timeOffRequest.route,
      path: AppRoute.timeOffRequest.route,
      builder: (context, state) => TimeOffRequestPage(),
    ),
    /*GoRoute(
      name: AppRoute.timeOffRequestDetails.route,
      path: AppRoute.timeOffRequestDetails.route,
      builder: (context, state) => TimeOffRequestDetailsPage(),
    ),*/
    GoRoute(
      name: AppRoute.calendar.route,
      path: AppRoute.calendar.route,
      builder: (context, state) => CalendarScreen(),
    ),
    GoRoute(
      name: AppRoute.manageProfile.route,
      path: AppRoute.manageProfile.route,
      builder: (context, state) => const ManageProfilePage(),
    ),
    GoRoute(
      name: AppRoute.changePassword.route,
      path: AppRoute.changePassword.route,
      builder: (context, state) => const ChangePasswordPage(),
    ),
    GoRoute(
      name: AppRoute.albums.route,
      path: AppRoute.albums.route,
      builder: (context, state) => const AlbumScreen(),
    ),
    GoRoute(
      name: AppRoute.manageUserSkills.route,
      path: AppRoute.manageUserSkills.route,
      builder: (context, state) => const ManageUserSkillsPage(),
    ),
    GoRoute(
      name: AppRoute.linkedDevices.route,
      path: AppRoute.linkedDevices.route,
      builder: (context, state) => const LinkedDevicesPage(),
    ),
    GoRoute(
      name: AppRoute.managePersonalPreference.route,
      path: AppRoute.managePersonalPreference.route,
      builder: (context, state) => const ManagePersonalPreferencePage(),
    ),
    GoRoute(
      name: AppRoute.searchEmployee.route,
      path: AppRoute.searchEmployee.route,
      builder: (context, state) => const EmployeeSearchPage(),
    ),
    GoRoute(
      name: AppRoute.notification.route,
      path: AppRoute.notification.route,
      builder: (context, state) => NotificationScreen(),
    ),
    GoRoute(
      name: AppRoute.companyPolicy.route,
      path: AppRoute.companyPolicy.route,
      builder: (context, state) => const CompanyPolicyPage(),
    ),
    GoRoute(
      name: AppRoute.kernelBookmark.route,
      path: AppRoute.kernelBookmark.route,
      builder: (context, state) => const KernelBookmarkPage(),
    ),
    GoRoute(
      name: AppRoute.articles.route,
      path: AppRoute.articles.route,
      builder: (context, state) => const ArticleScreen(),
    ),
    GoRoute(
      name: AppRoute.employeeOfTheMonth.route,
      path: AppRoute.employeeOfTheMonth.route,
      builder: (context, state) => EmployeeOfTheMonthPage(),
    ),
  ];
}

extension AppRoutesExtension on BuildContext {
  Future<dynamic> navigate(AppRoute route) async {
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
    GoRouter.of(this).replace(route.route);
  }
}
