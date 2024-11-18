import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/app_constant.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/app_dialog.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/setting_event.dart';
import 'bloc/setting_state.dart';
import 'model/setting_menu.dart';
import 'setting_bloc.dart';
import 'widget/setting_menu_card.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  static final List<SettingMenu> _settingsMenus = <SettingMenu>[
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuManageProfile'.tr(),
      icon: Assets.icSettings,
      onTap: (context) {
        context.navigateAndPush(AppRoute.manageProfile);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuHolidays'.tr(),
      icon: Assets.icBeachAccess,
      onTap: (context) {
        context.navigateAndPush(AppRoute.holiday);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuCompanyPolicy'.tr(),
      icon: Assets.icHardDrive,
      onTap: (context) {
        context.navigateAndPush(AppRoute.companyPolicy);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuKernelBookmarks'.tr(),
      icon: Assets.icBookmark,
      onTap: (context) {
        context.navigateAndPush(AppRoute.kernelBookmark);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuPrivacyPolicy'.tr(),
      icon: Assets.icEncrypted,
      onTap: (context) {
        UrlLauncherUtil.openUrl(AppConstant.privacyPolicyUrl);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuLogout'.tr(),
      icon: Assets.icLogout,
      onTap: (context) {
        // Log event
        AnalyticsEvent.logout.logEvent();

        AppDialog(
          title: 'settingsJourney_logoutDialog_title'.tr(),
          message: 'settingsJourney_logoutDialog_message'.tr(),
          positiveText: 'action_ok'.tr(),
          negativeText: 'action_cancel'.tr(),
          onPositiveClick: () {
            context.read<SettingBloc>().add(LogoutClickEvent());
          },
        ).show(context);
      },
    )
  ];

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.settings.logScreenView();

    // UI Widgets
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('settingsJourney_settingsScreen_title'.tr()),
          centerTitle: false,
          automaticallyImplyLeading: false,
          forceMaterialTransparency: true,
        ),
        body: BlocProvider(
          create: (_) => SettingBloc(
            profileRepository: context.read<ProfileRepository>(),
          ),
          child: BlocConsumer<SettingBloc, SettingState>(
            listenWhen: (previous, current) {
              return current is SettingLogoutState;
            },
            listener: (context, state) {
              context.navigateAndReplace(AppRoute.login);
            },
            builder: (context, state) {
              return ProgressView(
                isLoading: state is SettingLoadingState,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: _settingsMenus.length,
                  itemBuilder: (BuildContext context, int index) {
                    return SettingMenuCard(settingMenu: _settingsMenus[index]);
                  },
                  separatorBuilder: (context, index) {
                    return const SizedBox(height: 16);
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
