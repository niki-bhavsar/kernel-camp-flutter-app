import 'package:flutter/material.dart';

import '../../../../data/entity/model/time_off.dart';
import '../../../../util/intl_util.dart';
import 'time_off_leave_helper.dart';

class TimeOffTrackerCard extends StatelessWidget {
  final TimeOff? timeOff;

  const TimeOffTrackerCard({super.key, required this.timeOff});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: 3),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Row(
          children: <Widget>[
            Text(
              TimeOffLeaveHelper.leaveDayString(
                timeOff?.leaveDay,
                timeOff?.hours ?? 0,
              ),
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
              TimeOffLeaveHelper.leaveTypeString(timeOff?.leaveType),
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
                color: TimeOffLeaveHelper.leaveStatusColor(timeOff?.status),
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
