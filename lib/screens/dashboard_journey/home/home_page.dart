import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/dashboard.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/bloc/home_event.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/home_overview_card.dart';
import '../../../data/preference/session_pref.dart';
import '../../../theme/assets.dart';
import '../../../theme/colors.dart';
import '../../../util/intl_util.dart';
import '../../../widget/circle_profile_avatar.dart';
import '../../../widget/progress.dart';
import '../../../widget/state_view.dart';
import 'bloc/home_state.dart';
import 'home_bloc.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
      HomeBloc(
        dashboardRepository: GetIt.instance.get<DashboardRepository>(),
      )
        ..add(HomeFetchEvent()),
      child: _HomeScaffold(),
    );
  }
}

class _HomeScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: SvgPicture.asset(
              Assets.icNotificationActive,
              width: 24,
              height: 24,
              colorFilter: const ColorFilter.mode(
                appCustomGreenColor,
                BlendMode.dstIn,
              ),
            ),
          ),
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is HomeErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is HomeResultState) {
            return _HomeView(
              dashboardData: state.dashboardData.dashboardData,
            );
          } else if (state is HomeErrorState) {
            return StateView(
              title: "Something went wrong!",
              message: state.error,
            );
          }
          return ProgressView(
            isLoading: state is HomeLoadingState,
            child: const SizedBox(),
          );
        },
      ),

    );
  }
}

class _HomeView extends StatelessWidget {
  final Dashboard? dashboardData;
  const _HomeView({required this.dashboardData});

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
                      IntlUtil.convertToString(DateTime.now()) ?? "", // "Monday, May 13, 2024",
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
                    cardCount: dashboardData?.timeTracker.toString() ?? "",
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
                    cardCount:"${dashboardData?.leaveInfo?.totalAvailable.toString() ?? ""}/${dashboardData?.leaveInfo?.totalLeaves.toString() ?? ""}",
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
