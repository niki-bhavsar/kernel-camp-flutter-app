import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/dashboard.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/bloc/home_event.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/widget/home_list_page.dart';
import 'package:kernel_camp/screens/dashboard_journey/home/widget/home_overview_card.dart';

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
      create: (_) => HomeBloc(
        dashboardRepository: GetIt.instance.get<DashboardRepository>(),
      )..add(HomeFetchDashboardDataEvent()),
      child: _HomeScaffold(),
    );
  }
}

class _HomeScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('dashboardJourney_homeScreen_title'.tr()),
        centerTitle: false,
        automaticallyImplyLeading: false,
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       // context.navigateAndPush(AppRoute.notification);
        //     },
        //     icon: SvgPicture.asset(
        //       Assets.icNotificationActive,
        //       width: 24,
        //       height: 24,
        //       colorFilter: const ColorFilter.mode(
        //         appCustomGreenColor,
        //         BlendMode.dstIn,
        //       ),
        //     ),
        //   ),
        // ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is HomeErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is HomeResultState) {
            if (!state.isEventData) {
              context.read<HomeBloc>().add(HomeFetchCalendarEvent());
              return const SizedBox();
            } else {
              return _HomeView();
            }
          } else if (state is HomeErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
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
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<HomeBloc>();
    Dashboard? dashboardData = bloc.dashboardData;
    var sessionPref = GetIt.instance.get<SessionPref>();
    String userImage = sessionPref.getUserImage();
    String userName = sessionPref.getUserName();

    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        GestureDetector(
          onTap: () {
            context.navigateAndPush2(
                AppRoute.profile, sessionPref.getUserId().toString());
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
                                text:
                                    'dashboardJourney_homeScreen_Welcome'.tr(),
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        fontWeight: FontWeight.w400,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .inverseSurface)),
                            TextSpan(
                                text: userName.split(RegExp(" "))[0],
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        fontWeight: FontWeight.w600,
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary))
                          ],
                        ),
                      ),
                      Text(
                        IntlUtil.convertToString(DateTime.now()) ?? "",
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w400,
                              color:
                                  Theme.of(context).colorScheme.inverseSurface,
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
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'dashboardJourney_homeScreen_Overview_title'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context)
                      .colorScheme
                      .shadow, //appCustomBlackColor,
                ),
          ),
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: HomeOverviewCard(
                  cardColor: appCustomPinkColor,
                  countColor: Theme.of(context).colorScheme.error,
                  cardCount: dashboardData?.timeTracker.toString() ?? "",
                  cardImage: Assets.icTimeCard,
                  cardText: 'dashboardJourney_homeScreen_TimeCard_title'.tr(),
                  onTap: () {
                    context.navigateAndPush(AppRoute.timeTracker);
                  },
                ),
              ),
              const SizedBox(width: 24),
              Expanded(
                flex: 1,
                child: HomeOverviewCard(
                  cardColor: Theme.of(context).colorScheme.primaryContainer,
                  countColor: Theme.of(context).colorScheme.primary,
                  cardCount:
                      "${dashboardData?.leaveInfo?.totalAvailable.toString() ?? ""}/${dashboardData?.leaveInfo?.totalLeaves.toString() ?? ""}",
                  cardImage: Assets.icTimeOff,
                  cardText: 'dashboardJourney_homeScreen_TimeOff_title'.tr(),
                  onTap: () {
                    context.navigateAndPush(AppRoute.timeOffTracker);
                  },
                ),
              )
            ],
          ),
        ),
        /*const SizedBox(height: 16),
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 8),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          height: 60,
          decoration: BoxDecoration(
            color: appCustomLightestGray,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              SvgPicture.asset(
                Assets.icOverview,
                height: 30,
                width: 30,
              ),
              const SizedBox(width: 8),
              Text(
                'dashboardJourney_homeScreen_TimeOffRequest_title'.tr(),
                // "Monday, May 13, 2024",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w400,
                      color: appCustomDarkGray,
                    ),
              ),
              const Spacer(),
              Text(
                dashboardData?.leaveInfo?.totalPending.toString() ?? "",
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: appCustomBlackColor,
                    ),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),*/
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'dashboardJourney_homeScreen_TodayEvent_title'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color:
                    Theme.of(context).colorScheme.shadow //appCustomBlackColor,
                ),
          ),
        ),
        if (bloc.eventsList.isNotEmpty)
          HomeListPage(eventArray: bloc.eventsList)
        else
          GestureDetector(
            onTap: () {
              context.navigateAndPush(AppRoute.calendarView);
            },
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              height: 100,
              decoration: BoxDecoration(
                color: appCustomLightestGray,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                    'dashboardJourney_homeScreen_TodayEvent_noData'.tr(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        )),
              ),
            ),
          )
      ],
    );
  }
}
