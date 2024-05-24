import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/home_overview_card.dart';

import '../../../data/preference/session_pref.dart';
import '../../../theme/assets.dart';
import '../../../theme/colors.dart';
import '../../../widget/circle_profile_avatar.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return _HomeScaffold();
  }
}

class _HomeScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: false,
      ),
      body: _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var sessionPref = GetIt.instance.get<SessionPref>();
    String userImage = sessionPref.getUserImage();
    String userName = sessionPref.getUserName();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            height: 60,
            decoration: BoxDecoration(
              color: appCustomLightGreenColor,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[
                CircleProfileAvatar(
                  width: 42,
                  height: 42,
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
                                text: "Welcome Back ",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: appCustomDarkGray)),
                            TextSpan(
                                text: userName.split(RegExp(" "))[0],
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: appCustomGreenColor))
                          ],
                        ),
                      ),
                      Text(
                        "Monday, May 13, 2024",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w400,
                              color: appCustomDarkGray,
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
          const SizedBox(height: 16),
          Text(
            "Overview",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: appCustomBlackColor,
                ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
            child: Row(
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: HomeOverviewCard(
                    cardColor: appCustomPinkColor,
                    countColor: appCustomRedColor,
                    cardCount: "0.0",
                    cardImage: Assets.icTimeCard,
                    cardText: "Time Card",
                    onTap: (){
                      context.navigateAndPush(AppRoute.timeTracker);
                    },
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 1,
                  child: HomeOverviewCard(
                    cardColor: appCustomLightGreenColor,
                    countColor: appCustomGreenColor,
                    cardCount: "1.0/12.0",
                    cardImage: Assets.icTimeOff,
                    cardText: "Time Off",
                    onTap: () {
                      context.navigateAndPush(AppRoute.timeOffTracker);
                    },
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
