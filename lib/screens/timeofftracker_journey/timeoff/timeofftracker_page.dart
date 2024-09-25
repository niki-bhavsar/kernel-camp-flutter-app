import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/entity/model/time_off.dart';
import 'package:kernel_camp/data/entity/time_off_list_entity.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/timeofftracker_bloc.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeoffbalance_card.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeofftracker_filter_page.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/state_view.dart';

import '../addtimeoff/addtimeoff_page.dart';
import 'bloc/timeofftracker_event.dart';
import 'bloc/timeofftracker_state.dart';

class TimeOffTrackerPage extends StatelessWidget {
  final Map<String, String> _filter = {};

  TimeOffTrackerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimeOffTrackerBloc(
        timeOffRepository: GetIt.instance.get<TimeOffRepository>(),
      )..add(TimeOffTrackerFetchEvent()),
      child: ScaffoldBody(
        child: _TimeOffTrackerScaffold(_filter),
      ),
    );
  }
}

class _TimeOffTrackerScaffold extends StatelessWidget {
  final Map<String, String> filter;

  const _TimeOffTrackerScaffold(this.filter);

  @override
  Widget build(BuildContext context) {
    List<Manager>? managerArray;
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('timeOffJourney_timeOffScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
        actions: [
          IconButton(
            onPressed: () async {
              final result = await _modalBottomSheetMenu(context);
              if (result != null) {
                final newFilter = result as Map<String, String>;
                filter.clear();
                filter.addAll(newFilter);
                if (!context.mounted) return;
                context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFilterEvent(filter: filter));
              }
            },
            icon: SvgPicture.asset(
              Assets.icFilter,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(Theme.of(context).colorScheme.primary, BlendMode.srcIn),
            ),
          ),
        ],
      ),
      body: BlocConsumer<TimeOffTrackerBloc, TimeOffTrackerState>(
        listener: (context, state) {
          if (state is TimeOffTrackerErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is TimeOffTrackerResultState) {
            managerArray = state.timeOffList.managers;
            if (state.timeOffList.timeOffList.isEmpty) {
              return StateView(
                  title: 'timeOffJourney_timeOffScreen_title'.tr(),
                  message: 'timeOffJourney_timeOffScreen_noData'.tr(),
                  action: 'action_try_again'.tr(),
                  onAction: () {
                    context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFetchEvent());
                  });
            } else {
              return _TimeOffTrackerLeaveBalanceView(
                filter: filter,
                timeOffList: state.timeOffList,
              );
            }
          } else if (state is TimeOffTrackerErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              message: state.error,
              action: 'tryAgain_button_title'.tr(),
              onAction: () {
                context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFetchEvent());
              },
            );
          }
          return ProgressView(
            isLoading: state is TimeOffTrackerLoadingState,
            child: const SizedBox(),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // context.navigateAndPush(AppRoute.addTimeOff);
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTimeOffPage(managerArray: managerArray),
            ),
          ).then((value) {
            if (context.mounted) {
              context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFetchEvent());
            }
          });
        },
        child: Icon(
          Icons.add,
          color: Theme.of(context).colorScheme.surface,
        ),
      ),
    );
  }

  Future _modalBottomSheetMenu(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return TimeOffTrackerFilterPage(filter: Map<String, String>.from(filter));
      },
    );
  }
}

class _TimeOffTrackerLeaveBalanceView extends StatelessWidget {
  final Map<String, String> filter;
  final TimeOffListEntity timeOffList;

  const _TimeOffTrackerLeaveBalanceView({required this.filter, required this.timeOffList});

  @override
  Widget build(BuildContext context) {
    LeaveInfo? leaveInfo = timeOffList.leaveInfo;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'timeOffJourney_timeOffScreen_leaveBalance'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.inverseSurface,
                ),
          ),
        ),
        const SizedBox(height: 2),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Expanded(
                flex: 1,
                child: TimeOffBalanceCard(
                  availableLeave: leaveInfo?.availableSickLeaves ?? 0,
                  totalLeave: leaveInfo?.sickLeave ?? 0.0,
                  cardText: 'timeOffJourney_timeOffScreen_sick'.tr(),
                  cardColor: !isDarkMode(context)
                      ? const Color(0xFFE07470)
                      : Theme.of(context).colorScheme.error,
                  cardImage: Assets.icSick,
                  textColor: Theme.of(context).colorScheme.onInverseSurface,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: TimeOffBalanceCard(
                  availableLeave: leaveInfo?.availableCasualLeave ?? 0,
                  totalLeave: leaveInfo?.casualLeave ?? 0.0,
                  cardText: 'timeOffJourney_timeOffScreen_casual'.tr(),
                  cardColor:
                      !isDarkMode(context) ? const Color(0xFFDCBC63) : const Color(0xFFFFFFC5),
                  cardImage: Assets.icCasual,
                  textColor: Theme.of(context).colorScheme.onInverseSurface,
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 16),
        Expanded(
          child: _TimeOffTrackerList(
            filter: filter,
            timeOffList: timeOffList.timeOffList,
          ),
        )
      ],
    );
  }

  bool isDarkMode(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
}

class _TimeOffTrackerList extends StatelessWidget {
  final Map<String, String> filter;
  final List<TimeOff>? timeOffList;

  const _TimeOffTrackerList({required this.filter, required this.timeOffList});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            'timeOffJourney_timeOffScreen_leaveRequest'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.inverseSurface),
          ),
        ),
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            itemCount: timeOffList?.length ?? 0,
            itemBuilder: (BuildContext context, int index) {
              return _TimeOffTrackerCard(timeOff: timeOffList?[index]);
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 1);
            },
          ),
        )
      ],
    );
  }
}

class _TimeOffTrackerCard extends StatelessWidget {
  final TimeOff? timeOff;

  const _TimeOffTrackerCard({required this.timeOff});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: 3),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Row(
          children: <Widget>[
            Text(
              (timeOff?.leaveDay ?? 0) > 1
                  ? "${timeOff?.leaveDay} days"
                  : "${timeOff?.hours} Hours",
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.shadow,
                  ),
            ),
            SizedBox(
              height: 12,
              child: VerticalDivider(
                color: Theme.of(context).colorScheme.outline, //appCustomLightGray,
                thickness: 1,
              ),
            ),
            Text(
              timeOff?.leaveTypeString() ?? "",
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
            const Spacer(),
            Container(
              alignment: Alignment.center,
              width: 70,
              height: 24,
              decoration: BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).colorScheme.surface,
                  width: 1,
                ),
                color: timeOff?.statusColor(),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text(
                timeOff?.status ?? "",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.surface,
                    ),
              ),
            )
          ],
        ),
        subtitle: Text(
          overflow: TextOverflow.ellipsis,
          maxLines: 3,
          timeOff?.details ?? "",
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w400,
                color: Theme.of(context).colorScheme.shadow,
              ),
        ),
        leading: Card(
          color: Theme.of(context).colorScheme.surface,
          elevation: 0,
          clipBehavior: Clip.hardEdge,
          child: SizedBox(
            width: 64,
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    alignment: Alignment.center,
                    color: Theme.of(context).colorScheme.secondary,
                    child: Text(
                      "${IntlUtil.getMonth(timeOff?.startDate)}",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onSecondary,
                          ),
                    ),
                  ),
                ),
                const SizedBox(height: 2),
                Expanded(
                  child: Text(
                    "${timeOff?.startDate?.day}",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: Theme.of(context).colorScheme.onSurface,
                        ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
