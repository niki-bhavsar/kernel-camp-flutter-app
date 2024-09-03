import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/home_page.dart';
import 'package:kernel_camp/screens/employee_journey/employee_page.dart';
import 'package:kernel_camp/screens/setting_journey/setting_page.dart';
import 'package:kernel_camp/theme/assets.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int? _selectedTab;
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (Platform.isIOS || Platform.isAndroid) {
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        postAlert(message);
      });

      // Handle messages when the app is opened from a terminated state
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        postAlert(message);
      });

    }
    FirebaseMessaging.instance
        .getInitialMessage()
        .then((RemoteMessage? message) {
      if (message != null) {
        postAlert(message);
      }
    });
  }

  /*Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    // Initialize Firebase if necessary
    await Firebase.initializeApp();
    postAlert(message);
  }*/

  postAlert(RemoteMessage message) async {
    if (message.notification != null) {
      Map<String, dynamic> data = message.data;
      String? userId = data['user_id'];
      String? action = data['action'];
      showAlertDialog(message.notification!.title, message.notification!.body,
          userId, action);
    }
  }

  void showAlertDialog(
      String? title, String? body, String? userId, String? action) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title ?? 'Notification'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(body ?? 'You have received a new notification.'),
            ],
          ),
          actions: [
            TextButton(
              child: Text((action!.contains("BIRTHDAY") ||
                      action.contains("WORK_ANNIVERSARY"))
                  ? "View Profile"
                  : "OK"),
              onPressed: () {
                Navigator.of(context).pop();
                if (action.contains("BIRTHDAY") ||
                    action.contains("WORK_ANNIVERSARY")) {
                  final sessionPref = GetIt.instance.get<SessionPref>();
                  if (userId != sessionPref.getUserId()) {
                    context.navigateAndPush2(
                        AppRoute.profile, userId.toString());
                  }
                } else if (action.contains("TimeCard")) {
                  context.navigateAndPush(AppRoute.timeTracker);
                } else if (action.contains("TimeOff")) {
                  context.navigateAndPush(AppRoute.timeOffTracker);
                }
              },
            ),
            TextButton(
                child: const Text("Cancel"),
                onPressed: () {
                  Navigator.of(context).pop();
                })
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AdaptiveScaffold(
      useDrawer: false,
      selectedIndex: _selectedTab,
      onSelectedIndexChange: (int index) {
        setState(() {
          _selectedTab = index;
        });
      },
      destinations: <NavigationDestination>[
        NavigationDestination(
          icon: const _NavigationIcon(icon: Assets.icHome),
          selectedIcon: const _NavigationIcon(icon: Assets.icHomeFilled),
          label: 'dashboardJourney_tabHome_title'.tr(),
        ),
        NavigationDestination(
          icon: const _NavigationIcon(icon: Assets.icPerson),
          selectedIcon: const _NavigationIcon(icon: Assets.icPersonFilled),
          label: 'dashboardJourney_tabEmployee_title'.tr(),
        ),
        NavigationDestination(
          icon: const _NavigationIcon(icon: Assets.icSettings),
          selectedIcon: const _NavigationIcon(icon: Assets.icSettingsFilled),
          label: 'dashboardJourney_tabSettings_title'.tr(),
        ),
      ],
      body: (_) => _selectedPage(),
      smallBody: (_) => _selectedPage(),
    );
  }

  Widget _selectedPage() {
    if (_selectedTab == 1) {
      return const EmployeePage();
    } else if (_selectedTab == 2) {
      return const SettingPage();
    } else {
      return const HomePage();
    }
  }
}

class _NavigationIcon extends StatelessWidget {
  final String icon;
  const _NavigationIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(icon, width: 24, height: 24);
  }
}
