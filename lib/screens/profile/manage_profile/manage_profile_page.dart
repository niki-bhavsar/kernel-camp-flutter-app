import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/setting/model/setting_menu.dart';
import 'package:kernel_camp/screens/setting/widget/setting_menu_card.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

class ManageProfilePage extends StatelessWidget {
  const ManageProfilePage({super.key});

  static final List<SettingMenu> _menus = <SettingMenu>[
    SettingMenu(
      title: 'profileJourney_profileEditForm_title'.tr(),
      icon: Assets.icPerson,
      onTap: (context) {
        context.navigateAndPush(AppRoute.editProfile);
      },
    ),
    SettingMenu(
      title: 'profileJourney_manageProfileScreen_skills'.tr(),
      icon: Assets.icMilitaryTech,
      onTap: (context) {
        context.navigateAndPush(AppRoute.manageUserSkills);
      },
    ),
    SettingMenu(
      title: 'profileJourney_manageProfileScreen_changePassword'.tr(),
      icon: Assets.icPassword,
      onTap: (context) {
        context.navigateAndPush(AppRoute.changePassword);
      },
    ),
    SettingMenu(
      title: 'profileJourney_manageProfileScreen_linkedDevice'.tr(),
      icon: Assets.icLinkedDevice,
      onTap: (context) {
        context.navigateAndPush(AppRoute.linkedDevices);
      },
    ),
    SettingMenu(
      title: 'profileJourney_manageProfileScreen_preferences'.tr(),
      icon: Assets.icPreference,
      onTap: (context) {
        context.navigateAndPush(AppRoute.managePersonalPreference);
      },
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.manageProfile.logScreenView();

    // UI Widgets
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('profileJourney_manageProfileScreen_title'.tr()),
          centerTitle: false,
          forceMaterialTransparency: true,
        ),
        body: ListView.separated(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _menus.length,
          itemBuilder: (BuildContext context, int index) {
            return SettingMenuCard(
              settingMenu: _menus[index],
            );
          },
          separatorBuilder: (context, index) {
            return const SizedBox(height: 16);
          },
        ),
      ),
    );
  }
}
