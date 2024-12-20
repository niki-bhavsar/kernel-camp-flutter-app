import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/time_off_list_entity.dart';
import 'package:kernel_camp/screens/time_off_request/details/widget/leave_balance_view.dart';

import 'timeoff_tracker_list.dart';

class TimeOffTrackerLeaveBalanceView extends StatelessWidget {
  final Map<String, String> filter;
  final TimeOffListEntity timeOffList;

  const TimeOffTrackerLeaveBalanceView({
    super.key,
    required this.filter,
    required this.timeOffList,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        if (timeOffList.leaveInfo != null)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: LeaveBalanceView(leaveInfo: timeOffList.leaveInfo!),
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
