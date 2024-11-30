import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/setting/model/setting_menu.dart';
import 'package:kernel_camp/screens/setting/widget/setting_menu_card.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

class CompanyPolicyPage extends StatefulWidget {
  const CompanyPolicyPage({super.key});
  @override
  State<CompanyPolicyPage> createState() => _CompanyPolicyPageState();
}

class _CompanyPolicyPageState extends State<CompanyPolicyPage> {
  Map<String, String> policies = Environment.getCompanyPolicies();

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.companyPolicies.logScreenView();

    // UI Widgets
    final keys = policies.keys;
    return ScaffoldBody(
      child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Text('settingsJourney_settingsScreen_menuCompanyPolicy'.tr()),
            forceMaterialTransparency: true,
          ),
          body: RefreshIndicator(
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
          )),
    );
  }

  Future<void> _handleRefresh() async {
    setState(() {
      policies = Environment.getCompanyPolicies();
    });
  }
}
