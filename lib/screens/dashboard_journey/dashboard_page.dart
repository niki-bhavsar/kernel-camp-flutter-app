import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/firebase/messaging.dart';
import 'package:kernel_camp/screens/albums_journey/list/album_page.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/home_page.dart';
import 'package:kernel_camp/screens/employee_journey/employee_page.dart';
import 'package:kernel_camp/screens/setting_journey/setting/setting_page.dart';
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
    super.initState();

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
          icon: const _NavigationIcon(icon: Assets.icAlbums),
          selectedIcon: const _NavigationIcon(icon: Assets.icAlbumsFilled),
          label: 'dashboardJourney_tabAlbums_title'.tr(),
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
      return const AlbumPage();
    } else if (_selectedTab == 3) {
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
    return SvgPicture.asset(
      icon,
      width: 24,
      height: 24,
      colorFilter: ColorFilter.mode(
        Theme.of(context).colorScheme.onSurface,
        BlendMode.srcIn,
      ),
    );
  }
}
