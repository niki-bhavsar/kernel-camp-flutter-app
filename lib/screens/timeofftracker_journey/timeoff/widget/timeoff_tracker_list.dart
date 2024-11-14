import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/screens/timeofftracker_journey/timeoff/widget/timeoff_tracker_card.dart';

import '../../../../data/entity/model/time_off.dart';

class TimeOffTrackerList extends StatelessWidget {
  final Map<String, String> filter;
  final List<TimeOff>? timeOffList;

  const TimeOffTrackerList({super.key, required this.filter, required this.timeOffList});

  @override
  Widget build(BuildContext context) {
    timeOffList?.sort((a, b) {
      return b.endDate?.compareTo(a.endDate ?? DateTime.now()) ?? 0;
    });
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
            padding: const EdgeInsets.only(bottom: 72),
            itemCount: timeOffList?.length ?? 0,
            itemBuilder: (BuildContext context, int index) {
              return TimeOffTrackerCard(timeOff: timeOffList?[index]);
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
