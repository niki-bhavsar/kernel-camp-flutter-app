import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/screens/download/widget/download_page_large.dart';
import 'package:kernel_camp/screens/download/widget/download_page_small.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';

import 'widget/download_footer.dart';

class DownloadPage extends StatelessWidget {
  const DownloadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          color: Theme.of(context).colorScheme.surface,
        ),
        SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Image.asset(
            Assets.imgDownloadBackground,
            fit: BoxFit.cover,
          ),
        ),
        _DownloadScaffold(),
      ],
    );
  }
}

class _DownloadScaffold extends StatelessWidget {
  const _DownloadScaffold();

  @override
  Widget build(BuildContext context) {
    var pref = context.read<SessionPref>();
    var isLoggedIn = pref.isLoggedIn();

    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Image.asset(
          Assets.appLogoRectangle2,
          width: 144,
        ),
        toolbarHeight: 96,
        actions: [
          if (!isLoggedIn)
            SizedBox(
              width: 144,
              child: FilledButton(
                onPressed: () {
                  context.navigateAndReplace(AppRoute.login);
                },
                child: Text('downloadScreen_button_labelLogin'.tr()),
              ),
            ),
          if (isLoggedIn)
            OutlinedButton(
              onPressed: () {
                context.navigateAndReplace(AppRoute.dashboard);
              },
              style: ButtonStyle(
                padding: WidgetStateProperty.all(
                  EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                ),
              ),
              child: Row(
                children: [
                  CircleProfileAvatar(
                    size: 36,
                    imageUrl: pref.getUserImage(),
                  ),
                  SizedBox(width: 8),
                  Text('downloadScreen_button_labelMyAccount'.tr()),
                ],
              ),
            ),
          SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: LayoutBuilder(
            builder: (context, constrains) {
              if (constrains.maxWidth >= 600) {
                return const DownloadPageLarge();
              } else {
                return const DownloadPageSmall();
              }
            },
          )),
          Container(
            color: Theme.of(context).colorScheme.primary,
            width: double.infinity,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 48, vertical: 28),
            child: LayoutBuilder(builder: (context, constrains) {
              return DownloadFooter(isMobile: constrains.maxWidth < 600);
            }),
          )
        ],
      ),
    );
  }
}
