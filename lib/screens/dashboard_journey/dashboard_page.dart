import 'package:flutter/material.dart';
import 'package:flutter_adaptive_scaffold/flutter_adaptive_scaffold.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/home_page.dart';
import 'package:kernel_camp/screens/employee_journey/employee_page.dart';
import 'package:kernel_camp/screens/settings_journey/settings_page.dart';
import 'package:kernel_camp/theme/assets.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int? _selectedTab;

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
      destinations: const<NavigationDestination>[
        NavigationDestination(
          icon:  _NavigationIcon(icon: Assets.icHome),
          selectedIcon: _NavigationIcon(icon: Assets.icHomeFilled),
          label: 'Home',
        ),
        NavigationDestination(
          icon:  _NavigationIcon(icon: Assets.icPerson),
          selectedIcon: _NavigationIcon(icon: Assets.icPersonFilled),
          label: 'Employee',
        ),
        NavigationDestination(
          icon:  _NavigationIcon(icon: Assets.icSettings),
          selectedIcon: _NavigationIcon(icon: Assets.icSettingsFilled),
          label: 'Settings',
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
      return const SettingsPage();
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

