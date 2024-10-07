import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeoff_tracker_list.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeoffbalance_card.dart';
import '../../../../data/entity/model/leave_info.dart';
import '../../../../data/entity/time_off_list_entity.dart';
import '../../../../theme/assets.dart';

class TimeOffTrackerLeaveBalanceView extends StatelessWidget {
  final Map<String, String> filter;
  final TimeOffListEntity timeOffList;

  const TimeOffTrackerLeaveBalanceView(
      {super.key, required this.filter, required this.timeOffList});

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
          child: TimeOffTrackerList(
            filter: filter,
            timeOffList: timeOffList.timeOffList,
          ),
        )
      ],
    );
  }

  bool isDarkMode(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
}
