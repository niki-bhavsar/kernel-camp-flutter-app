import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';

class DashboardUserCard extends StatelessWidget {
  const DashboardUserCard({super.key});

  @override
  Widget build(BuildContext context) {
    final sessionPref = GetIt.instance.get<SessionPref>();
    String userImage = sessionPref.getUserImage();
    String userName = sessionPref.getUserName();

    return GestureDetector(
      onTap: () {
        context.navigateAndPush2(AppRoute.profile, sessionPref.getUserId().toString());
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        margin: const EdgeInsets.symmetric(horizontal: 8),
        height: 60,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          children: <Widget>[
            CircleProfileAvatar(
              size: 42,
              imageUrl: userImage,
            ),
            const SizedBox(width: 8),
            Expanded(
              flex: 1,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  RichText(
                    text: TextSpan(
                      children: <TextSpan>[
                        TextSpan(
                            text: 'dashboardJourney_homeScreen_Welcome'.tr(),
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).colorScheme.inverseSurface)),
                        TextSpan(
                            text: userName.split(RegExp(" "))[0],
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: Theme.of(context).colorScheme.primary))
                      ],
                    ),
                  ),
                  Text(
                    IntlUtil.convertToString(DateTime.now()) ?? "",
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: Theme.of(context).colorScheme.inverseSurface,
                        ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            SvgPicture.asset(
              Assets.icRightArrow,
              height: 12,
              width: 12,
            ),
            const SizedBox(width: 8),
          ],
        ),
      ),
    );
  }
}
