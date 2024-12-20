import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/firebase/messaging.dart';
import 'package:kernel_camp/screens/album/list/album_screen.dart';
import 'package:kernel_camp/screens/employee/list/employee_page.dart';
import 'package:kernel_camp/screens/setting/setting_page.dart';
import 'package:kernel_camp/widget/svg_icons.dart';

import '../home/home_page.dart';
import '../reports/insights/insights_page.dart';

class HomeMenuScreen extends StatefulWidget {
  const HomeMenuScreen({super.key});

  @override
  State<HomeMenuScreen> createState() => _HomeMenuScreenState();
}

class _HomeMenuScreenState extends State<HomeMenuScreen> {
  int? _selectedTab;

  @override
  void initState() {
    super.initState();

    // Log dashboard screen view
    Future.delayed(Duration(seconds: 2), () {
      AnalyticsEvent.dashboard.logEvent();
    });

    messaging.setup();

    setupInteractedMessage();
  }

  Future<void> setupInteractedMessage() async {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      final ctx = context;
      if (ctx.mounted) messaging.onMessage(ctx, message);
    });

    // Get any messages which caused the application to open from a terminated state.
    final initialMessage = await FirebaseMessaging.instance.getInitialMessage();

    final tmpContext = context;
    if (initialMessage != null && tmpContext.mounted) {
      messaging.onMessage(tmpContext, initialMessage);
    }

    // Handle messages when the app is opened from a terminated state
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      final ctx = context;
      if (ctx.mounted) messaging.onMessage(ctx, message);
    });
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
      internalAnimations: false,
      destinations: <NavigationDestination>[
        NavigationDestination(
          icon: const _NavigationIcon(icon: SvgIcons.home),
          selectedIcon: const _NavigationIcon(icon: SvgIcons.homeFilled),
          label: 'dashboardJourney_tabHome_title'.tr(),
        ),
        NavigationDestination(
          icon: const _NavigationIcon(icon: SvgIcons.person),
          selectedIcon: const _NavigationIcon(icon: SvgIcons.personFilled),
          label: 'dashboardJourney_tabEmployee_title'.tr(),
        ),
        if (context.read<SessionPref>().isManager())
          NavigationDestination(
            icon: const _NavigationIcon(icon: SvgIcons.monitoring),
            selectedIcon: const _NavigationIcon(icon: SvgIcons.monitoring),
            label: 'dashboardJourney_tabReports_title'.tr(),
          ),
        NavigationDestination(
          icon: const _NavigationIcon(icon: SvgIcons.albums),
          selectedIcon: const _NavigationIcon(icon: SvgIcons.albumsFilled),
          label: 'dashboardJourney_tabAlbums_title'.tr(),
        ),
        NavigationDestination(
          icon: const _NavigationIcon(icon: SvgIcons.settings),
          selectedIcon: const _NavigationIcon(icon: SvgIcons.settingsFilled),
          label: 'dashboardJourney_tabSettings_title'.tr(),
        ),
      ],
      body: (_) => _selectedPage(),
      smallBody: (_) => _selectedPage(),
    );
  }

  Widget _selectedPage() {
    bool admin = context.read<SessionPref>().isManager();

    if (_selectedTab == 1) {
      return const EmployeePage();
    } else if (admin && _selectedTab == 2) {
      return const InsightsPage();
    } else if ((admin && _selectedTab == 3) || _selectedTab == 2) {
      return const AlbumScreen();
    } else if ((admin && _selectedTab == 4) || _selectedTab == 3) {
      return const SettingPage();
    } else {
      return const HomePage();
    }
  }
}

class _NavigationIcon extends StatelessWidget {
  final SvgIcons icon;

  const _NavigationIcon({required this.icon});

  @override
  Widget build(BuildContext context) {
    return SvgIcon(
      icon,
      size: 24,
      color: Theme.of(context).colorScheme.onSurface,
    );
  }
}
