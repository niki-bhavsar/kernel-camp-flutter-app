import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/firebase/remote_config.dart';
import 'package:kernel_camp/screens/setting/model/setting_menu.dart';
import 'package:kernel_camp/screens/setting/widget/setting_menu_card.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

class CompanyPolicyPage extends StatelessWidget {
  const CompanyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.companyPolicies.logScreenView();

    // UI Widgets
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('settingsJourney_settingsScreen_menuCompanyPolicy'.tr()),
          forceMaterialTransparency: true,
        ),
        body: _CompanyPolicyPageScaffold(),
      ),
    );
  }
}

class _CompanyPolicyPageScaffold extends StatefulWidget {
  const _CompanyPolicyPageScaffold();

  @override
  State<_CompanyPolicyPageScaffold> createState() => _CompanyPolicyPageScaffoldState();
}

class _CompanyPolicyPageScaffoldState extends State<_CompanyPolicyPageScaffold> {
  Map<String, String> policies = Environment.getCompanyPolicies();

  @override
  Widget build(BuildContext context) {
    final keys = policies.keys;
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: keys.length,
        itemBuilder: (BuildContext context, int index) {
          String key = keys.elementAt(index);
          return SettingMenuCard(
            settingMenu: SettingMenu(
              title: key,
              onTap: (context) {
                UrlLauncherUtil.openUrl(policies[key] ?? "");
              },
            ),
          );
        },
        separatorBuilder: (context, index) {
          return const SizedBox(height: 16);
        },
      ),
    );
  }

  Future<void> _handleRefresh() async {
    await RemoteConfig.instance.fetchAndActivate();
    setState(() {
      policies = Environment.getCompanyPolicies();
    });
  }
}
