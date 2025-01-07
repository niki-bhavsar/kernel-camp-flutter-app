import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/screens/time_off_tracker/list/widget/timeoffbalance_card.dart';
import 'package:kernel_camp/theme/assets.dart';

class LeaveBalanceView extends StatelessWidget {
  final LeaveInfo leaveInfo;
  const LeaveBalanceView({super.key, required this.leaveInfo});

  int getCrossAxisCount(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;
    if (deviceWidth < 600) return 2;
    return (deviceWidth / 240).toInt();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4.0),
          child: Text(
            'timeOffJourney_timeOffScreen_leaveBalance'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.inverseSurface,
                ),
          ),
        ),
        const SizedBox(height: 2),
        StaggeredGrid.count(
          crossAxisCount: getCrossAxisCount(context),
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          children: [
            TimeOffBalanceCard(
              availableLeave: leaveInfo.availableSickLeaves ?? 0,
              totalLeave: leaveInfo.sickLeave ?? 0.0,
              cardText: 'timeOffJourney_timeOffScreen_sick'.tr(),
              cardColor: !isDarkMode(context)
                  ? const Color(0xFFE07470)
                  : Theme.of(context).colorScheme.error,
              cardImage: Assets.icSick,
              textColor: Theme.of(context).colorScheme.onInverseSurface,
            ),
            TimeOffBalanceCard(
              availableLeave: leaveInfo.availableCasualLeave ?? 0,
              totalLeave: leaveInfo.casualLeave ?? 0.0,
              cardText: 'timeOffJourney_timeOffScreen_casual'.tr(),
              cardColor: !isDarkMode(context) ? const Color(0xFFDCBC63) : const Color(0xFFFFFFC5),
              cardImage: Assets.icCasual,
              textColor: Theme.of(context).colorScheme.onInverseSurface,
            ),
            TimeOffBalanceCard(
              availableLeave: leaveInfo.availablePaidLeaves ?? 0,
              totalLeave: leaveInfo.paidLeave ?? 0.0,
              cardText: 'timeOffJourney_timeOffScreen_paid'.tr(),
              cardColor: !isDarkMode(context) ? const Color(0xFF40A578) : const Color(0xFFC8F0D7),
              cardImage: Assets.icBeachAccess,
              textColor: Theme.of(context).colorScheme.onInverseSurface,
            ),
            TimeOffBalanceCard(
              availableLeave: leaveInfo.totalAvailable ?? 0,
              totalLeave: leaveInfo.totalLeaves ?? 0.0,
              cardText: 'timeOffJourney_timeOffScreen_total'.tr(),
              cardColor: !isDarkMode(context) ? const Color(0xFF0D92F4) : const Color(0xFFBFDAFF),
              cardImage: Assets.icTimeCard,
              textColor: Theme.of(context).colorScheme.onInverseSurface,
            ),
          ],
        ),
      ],
    );
  }

  bool isDarkMode(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
}
