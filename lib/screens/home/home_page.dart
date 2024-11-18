import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/dashboard.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/article/list/trending/trending_article_list.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/home_event.dart';
import 'bloc/home_state.dart';
import 'home_bloc.dart';
import 'widget/home_list_page.dart';
import 'widget/home_overview_card.dart';
import 'widget/home_state_view.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.dashboard.logScreenView();

    return BlocProvider(
      create: (_) => HomeBloc(
        dashboardRepository: context.read<DashboardRepository>(),
        contactRepository: context.read<ContactRepository>(),
      )..add(HomeFetchDashboardDataEvent()),
      child: ScaffoldBody(
        child: _HomeScaffold(),
      ),
    );
  }
}

class _HomeScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Analytics.instance.logScreenView("Home", "home");
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('dashboardJourney_homeScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
        actions: [
          AppIconButton(
            onPressed: () {
              context.navigateAndPush(AppRoute.notification);
            },
            icon: Icons.notifications_active_outlined,
          ),
          SizedBox(width: 16),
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
            if (!state.isEventData) {
              context.read<HomeBloc>().add(HomeFetchCalendarEvent());
              return const SizedBox();
            } else {
              return Padding(
                padding: const EdgeInsets.all(8),
                child: _HomeView(),
              );
            }
          } else {
            return HomeStateView(state: state);
          }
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

    return ListView(
      children: <Widget>[
        GestureDetector(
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
        ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'dashboardJourney_homeScreen_Overview_title'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.shadow, //appCustomBlackColor,
                ),
          ),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: HomeOverviewCard(
                  cardColor: isDarkMode(context)
                      ? Theme.of(context).colorScheme.onInverseSurface
                      : Theme.of(context).colorScheme.errorContainer,
                  countColor: Theme.of(context).colorScheme.error,
                  cardCount: "80/80",
                  cardImage: Assets.icTimeCard,
                  cardText: 'dashboardJourney_homeScreen_TimeCard_title'.tr(),
                  onTap: () {
                    context.navigateAndPush(AppRoute.timeTracker);
                  },
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                flex: 1,
                child: HomeOverviewCard(
                  cardColor: isDarkMode(context)
                      ? Theme.of(context).colorScheme.onInverseSurface
                      : Color(0xFF4477CE).withOpacity(0.2),
                  countColor:
                      isDarkMode(context) ? Color(0xFF5AB2FF).withOpacity(1) : Color(0xFF4477CE),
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
        const SizedBox(height: 8),
        if (GetIt.instance.get<SessionPref>().isAdmin())
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            clipBehavior: Clip.hardEdge,
            child: InkWell(
                onTap: () {
                  context.navigateAndPush(AppRoute.timeOffRequest);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 65,
                    child: Row(
                      mainAxisSize: MainAxisSize.max,
                      children: <Widget>[
                        SvgPicture.asset(
                          Assets.icOverview,
                          height: 30,
                          width: 30,
                          colorFilter: ColorFilter.mode(
                            Theme.of(context).colorScheme.onSurface,
                            BlendMode.srcIn,
                          ),
                        ),
                        SizedBox(
                          width: 8,
                        ),
                        Text(
                          'dashboardJourney_homeScreen_TimeOffRequest_title'.tr(),
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(fontWeight: FontWeight.w500),
                        ),
                        Spacer(),
                        Text(
                          dashboardData?.timeOff.toString() ?? "",
                          style: Theme.of(context)
                              .textTheme
                              .titleLarge
                              ?.copyWith(fontWeight: FontWeight.w600),
                        )
                      ],
                    ),
                  ),
                )),
          ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                'dashboardJourney_homeScreen_TodayEvent_title'.tr(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.shadow //appCustomBlackColor,
                    ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: TextButton(
                onPressed: () {
                  context.navigateAndPush(AppRoute.calendar);
                },
                child: Text(
                  "View All",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                ),
              ),
            ),
          ],
        ),
        if (bloc.eventsList.isNotEmpty)
          HomeListPage(eventArray: bloc.eventsList)
        else
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            clipBehavior: Clip.hardEdge,
            child: InkWell(
              onTap: () {
                context.navigateAndPush(AppRoute.calendar);
              },
              child: SizedBox(
                width: double.infinity,
                height: 120,
                child: Center(
                  child: Text(
                    'dashboardJourney_homeScreen_TodayEvent_noData'.tr(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                ),
              ),
            ),
          ),
        const SizedBox(height: 8),
        TrendingArticleList()
      ],
    );
  }

  bool isDarkMode(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
}
