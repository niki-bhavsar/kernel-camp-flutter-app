import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/dashboard.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/article/list/trending/trending_article_list.dart';
import 'package:kernel_camp/screens/home/widget/dashboard_user_card.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/home_event.dart';
import 'bloc/home_state.dart';
import 'home_bloc.dart';
import 'widget/dashboard_subtitle.dart';
import 'widget/dashboard_time_off_request_card.dart';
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
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('dashboardJourney_homeScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
        actions: [
          AppIconButton(
            onPressed: () async {
              await context.navigateAndPush(AppRoute.notification);
              if (context.mounted) {
                context.read<HomeBloc>().add(HomeFetchDashboardDataEvent());
              }
            },
            icon: Icons.notifications_active_outlined,
          ),
          SizedBox(width: 16),
          AppIconButton(
            onPressed: () async {
              context.navigateAndPush(AppRoute.employeeOfTheMonth);
            },
            child: SvgPicture.asset(
              Assets.icEditorChoice,
              width: 23,
              height: 23,
              colorFilter: ColorFilter.mode(
                Theme.of(context).colorScheme.primary,
                BlendMode.srcIn,
              ),
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: BlocConsumer<HomeBloc, HomeState>(
        listener: (context, state) {
          if (state is HomeErrorState && state.error?.isAuthError() == true) {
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
                child: HomeView(),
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

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<HomeBloc>();
    Dashboard? dashboardData = bloc.dashboardData;
    final leaveInfo = dashboardData?.leaveInfo;
    return RefreshIndicator(
      onRefresh: _handleRefresh,
      child: ListView(
        children: <Widget>[
          DashboardUserCard(),
          const SizedBox(height: 16),
          DashboardSubtitle(
            title: 'dashboardJourney_homeScreen_Overview_title'.tr(),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: timeTrackerCard(context, dashboardData?.timeTrackerInfo),
                ),
                const SizedBox(width: 16),
                Expanded(
                  flex: 1,
                  child: timeOffCard(context, leaveInfo),
                )
              ],
            ),
          ),
          const SizedBox(height: 8),
          if (GetIt.instance.get<SessionPref>().isManager())
            DashboardTimeOffRequestCard(
              requestCount: dashboardData?.timeOffRequestCount ?? 0,
            ),
          DashboardSubtitle(
            title: 'dashboardJourney_homeScreen_TodayEvent_title'.tr(),
            onViewAllClick: () async {
              await context.navigateAndPush(AppRoute.calendar);
            },
          ),
          HomeListPage(events: bloc.eventsList),
          const SizedBox(height: 8),
          TrendingArticleList()
        ],
      ),
    );
  }

  Widget timeOffCard(BuildContext context, LeaveInfo? leaveInfo) {
    final lightColor = Color(0xFF4477CE);
    final darkColor = Color(0xFF5AB2FF);
    return HomeOverviewCard(
      cardColor: isDarkMode(context)
          ? Theme.of(context).colorScheme.onInverseSurface
          : lightColor.withValues(alpha: 0.2),
      countColor: isDarkMode(context) ? darkColor.withValues(alpha: 0.75) : lightColor,
      cardCount: getTimeOffText(leaveInfo),
      cardImage: Assets.icTimeOff,
      cardText: 'dashboardJourney_homeScreen_TimeOff_title'.tr(),
      onTap: () async {
        await context.navigateAndPush(AppRoute.timeOffTracker);
        if (context.mounted) {
          context.read<HomeBloc>().add(HomeFetchDashboardDataEvent());
        }
      },
    );
  }

  Widget timeTrackerCard(BuildContext context, TimeTrackerInfo? timeTrackerInfo) {
    Color lightColor = Color(0xFF4CAF50);
    Color darkColor = Color(0xFF388E3C);
    final missingHours = timeTrackerInfo?.missingHours ?? 0;
    final isAdmin = context.read<SessionPref>().isAdmin();
    if (!isAdmin && missingHours > 2) {
      lightColor = Color(0xFFEF5350);
      darkColor = Theme.of(context).colorScheme.error;
    }

    return HomeOverviewCard(
      cardColor: isDarkMode(context)
          ? Theme.of(context).colorScheme.onInverseSurface
          : lightColor.withValues(alpha: 0.2),
      countColor: isDarkMode(context) ? darkColor : lightColor,
      cardCount: getTimeCardText(timeTrackerInfo, isAdmin),
      cardImage: Assets.icTimeCard,
      cardText: 'dashboardJourney_homeScreen_TimeCard_title'.tr(),
      onTap: () async {
        await context.navigateAndPush(AppRoute.timeTracker);
        if (context.mounted) {
          context.read<HomeBloc>().add(HomeFetchDashboardDataEvent());
        }
      },
    );
  }

  Future<void> _handleRefresh() async {
    context.read<HomeBloc>().add(HomeFetchDashboardDataEvent());
  }

  String getTimeCardText(TimeTrackerInfo? info, bool isAdmin) {
    if (isAdmin) {
      return info?.submittedHours.toString() ?? "0";
    }
    return "${info?.submittedHours.toString() ?? "0"}/${info?.totalHours.toString() ?? "0"}";
  }

  String getTimeOffText(LeaveInfo? info) {
    return "${info?.totalAvailable.toString() ?? "0"}/${info?.totalLeaves.toString() ?? "0"}";
  }

  bool isDarkMode(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
}
