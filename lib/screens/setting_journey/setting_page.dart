import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/app_constant.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/screens/setting_journey/bloc/setting_event.dart';
import 'package:kernel_camp/screens/setting_journey/bloc/setting_state.dart';
import 'package:kernel_camp/screens/setting_journey/setting_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'model/setting_menu.dart';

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
    // SettingMenu(
    //   title: 'settingsJourney_settingsScreen_menuManageNotifications'.tr(),
    //   icon: Assets.icNotification,
    //   onTap: (context) {
    //   },
    // ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuHolidays'.tr(),
      icon: Assets.icBeachAccess,
      onTap: (context) {
        context.navigateAndPush(AppRoute.holiday);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuAboutKernel'.tr(),
      icon: Assets.icInfo,
      onTap: (context) {
        UrlLauncherUtil.openUrl(AppConstant.aboutKernelCampUrl);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuCompanyPolicy'.tr(),
      icon: Assets.icInfo,
      onTap: (context) {
        UrlLauncherUtil.openUrl(Environment.companyPolicyUrl);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuPrivacyPolicy'.tr(),
      icon: Assets.icEncrypted,
      onTap: (context) {
        context.navigateAndPush(AppRoute.privacyPolicy);
      },
    ),
    SettingMenu(
      title: 'settingsJourney_settingsScreen_menuLogout'.tr(),
      icon: Assets.icLogout,
      onTap: (context) {
        _showLogoutDialog(context);
      },
    )
  ];

  @override
  Widget build(BuildContext context) {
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
            settingRepository: GetIt.instance.get<SettingRepository>(),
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

Future<void> _showLogoutDialog(BuildContext rootContext) {
  return showDialog<void>(
    context: rootContext,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text(
          'settingsJourney_logoutDialog_title'.tr(),
          style: Theme.of(context).textTheme.titleMedium,
        ),
        content: Text(
          'settingsJourney_logoutDialog_message'.tr(),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
        actions: <Widget>[
          TextButton(
            style: TextButton.styleFrom(
              textStyle: Theme.of(context).textTheme.labelLarge,
            ),
            child: Text('dialog_button_labelCancel'.tr().toUpperCase()),
            onPressed: () {
              Navigator.of(context).pop();
            },
          ),
          TextButton(
            style: TextButton.styleFrom(
              textStyle: Theme.of(context).textTheme.labelLarge,
            ),
            child: Text('dialog_button_labelOK'.tr().toUpperCase()),
            onPressed: () {
              Navigator.of(context).pop();
              rootContext.read<SettingBloc>().add(LogoutClickEvent());
            },
          ),
        ],
      );
    },
  );
}

class SettingMenuCard extends StatelessWidget {
  final SettingMenu settingMenu;

  const SettingMenuCard({super.key, required this.settingMenu});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      tileColor: Theme.of(context).colorScheme.onInverseSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      title: Text(
        settingMenu.title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      trailing: const Icon(Icons.navigate_next_rounded),
      leading: CircleAvatar(
        backgroundColor: Theme.of(context).colorScheme.primaryContainer,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SvgPicture.asset(
            settingMenu.icon,
            width: 24,
            height: 24,
            colorFilter: ColorFilter.mode(
              Theme.of(context).colorScheme.onSurface,
              BlendMode.srcIn,
            ),
          ),
        ),
      ),
      onTap: () {
        settingMenu.onTap(context);
      },
    );
  }
}
