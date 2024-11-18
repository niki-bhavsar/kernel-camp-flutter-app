import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/time_off_request.dart';
import 'package:kernel_camp/util/intl_util.dart';

class TimeOffRequestCard extends StatelessWidget {
  final TimeOffRequest? timeOffRequest;

  const TimeOffRequestCard({super.key, required this.timeOffRequest});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: 3),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        title: Text(
          timeOffRequest?.userName ?? "",
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.shadow,
              ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: <Widget>[
              Text(
                (timeOffRequest?.leaveDay ?? 0) > 1
                    ? "${timeOffRequest?.leaveDay} days"
                    : "${timeOffRequest?.hours} Hours",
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
                timeOffRequest?.leaveTypeString() ?? "",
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
                  color: timeOffRequest?.statusColor(),
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  timeOffRequest?.status ?? "",
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.surface,
                      ),
                ),
              )
            ]),
            Text(
              overflow: TextOverflow.ellipsis,
              maxLines: 3,
              timeOffRequest?.details ?? "",
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Theme.of(context).colorScheme.shadow,
                  ),
            ),
          ],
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
                      "${IntlUtil.getMonth(timeOffRequest?.startDate)}",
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
                    "${timeOffRequest?.startDate.day}",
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
        onTap: () {
          // context.navigateAndPush(AppRoute.timeOffDetails);
        },
      ),
    );
  }
}
