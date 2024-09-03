import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/data/entity/model/manager.dart';
import 'package:kernel_camp/data/entity/model/time_off.dart';
import 'package:kernel_camp/data/entity/time_off_list_entity.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeoffbalance_card.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeofftracker_filter_page.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/timeofftracker_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/util/intl_util.dart';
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
      child: _TimeOffTrackerScaffold(_filter),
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
      appBar: AppBar(
        title: Text('timeOffJourney_timeOffScreen_title'.tr()),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () async {
              final result = await _modalBottomSheetMenu(context);
              if (result != null) {
                final newFilter = result as Map<String, String>;
                filter.clear();
                filter.addAll(newFilter);
                if (!context.mounted) return;
                context
                    .read<TimeOffTrackerBloc>()
                    .add(TimeOffTrackerFilterEvent(filter: filter));
              }
            },
            icon: SvgPicture.asset(
              Assets.icFilter,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                  Theme.of(context).colorScheme.primary, BlendMode.srcIn),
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
              );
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
        return TimeOffTrackerFilterPage(
            filter: Map<String, String>.from(filter));
      },
    );
  }
}

class _TimeOffTrackerLeaveBalanceView extends StatelessWidget {
  final Map<String, String> filter;
  final TimeOffListEntity timeOffList;

  const _TimeOffTrackerLeaveBalanceView(
      {required this.filter, required this.timeOffList});
  @override
  Widget build(BuildContext context) {
    LeaveInfo? leaveInfo = timeOffList.leaveInfo;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'timeOffJourney_timeOffScreen_leaveBalance'.tr(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.inverseSurface),
            )),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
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
                      cardColor: Theme.of(context).colorScheme.error,
                      cardImage: Assets.icSick)),
              const SizedBox(width: 10),
              Expanded(
                  child: TimeOffBalanceCard(
                      availableLeave: leaveInfo?.availableCasualLeave ?? 0,
                      totalLeave: leaveInfo?.casualLeave ?? 0.0,
                      cardText: 'timeOffJourney_timeOffScreen_casual'.tr(),
                      cardColor: appCustomYellowColor,
                      cardImage: Assets.icCasual))
            ],
          ),
        ),
        const SizedBox(height: 20),
        Expanded(
            child: _TimeOffTrackerList(
          filter: filter,
          timeOffList: timeOffList.timeOffList,
        ))
      ],
    );
  }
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
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text(
              'timeOffJourney_timeOffScreen_leaveRequest'.tr(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.inverseSurface),
            )),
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
        ))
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
        color: Theme.of(context).colorScheme.surface,
        elevation: 1.0,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 5),
          child: ListTile(
            visualDensity: const VisualDensity(vertical: 3),
            // to expand
            title: IntrinsicHeight(
                child: Row(
              children: <Widget>[
                Text(
                  (timeOff?.leaveDay ?? 0) > 1
                      ? "${timeOff?.leaveDay} day(s)"
                      : "${timeOff?.hours} Hour(s)",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: Theme.of(context).colorScheme.shadow),
                ),
                VerticalDivider(
                  color: Theme.of(context)
                      .colorScheme
                      .outline, //appCustomLightGray,
                  thickness: 1,
                ),
                Text(
                  timeOff?.leaveTypeString() ?? "",
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w300,
                      color: Theme.of(context).colorScheme.outline),
                ),
                const Spacer(),
                Container(
                  alignment: Alignment.center,
                  width: 70,
                  height: 22,
                  decoration: BoxDecoration(
                    border: Border.all(
                        color: Theme.of(context).colorScheme.surface, width: 1),
                    color: timeOff?.statusColor(),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    timeOff?.status ?? "",
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: Theme.of(context).colorScheme.surface),
                  ),
                )
              ],
            )),
            subtitle: Text(
              overflow: TextOverflow.ellipsis,
              maxLines: 3,
              timeOff?.details ?? "",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.shadow),
            ),
            leading: Container(
              decoration: BoxDecoration(
                border: Border.all(
                    color: Theme.of(context).colorScheme.outline, width: 0.5),
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(8),
              ),
              height: MediaQuery.of(context).size.height,
              width: 70,
              child: Column(
                children: [
                  Expanded(
                      flex: 1,
                      child: Container(
                          padding: const EdgeInsets.only(top: 5),
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(8),
                                topRight: Radius.circular(8)),
                            color: appCustomTealColor,
                          ),
                          width: 70,
                          child: Text(
                              "${IntlUtil.getMonth(timeOff?.startDate)}",
                              textAlign: TextAlign.center,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleSmall
                                  ?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: Theme.of(context)
                                          .colorScheme
                                          .surface)))),
                  const SizedBox(height: 2),
                  Expanded(
                      child: Text(
                    "${timeOff?.startDate?.day}",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600, color: appCustomTealColor),
                  ))
                ],
              ),
            ),
            onTap: () {},
          ),
        ));
  }
}
