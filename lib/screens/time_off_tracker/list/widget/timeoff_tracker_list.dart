import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/time_off.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/state_view.dart';

import 'timeoff_tracker_card.dart';

class TimeOffTrackerList extends StatelessWidget {
  final Map<String, String> filter;
  final List<TimeOff>? timeOffList;

  const TimeOffTrackerList({super.key, required this.filter, required this.timeOffList});

  @override
  Widget build(BuildContext context) {
    timeOffList?.sort((a, b) {
      return b.endDate?.compareTo(a.endDate ?? DateTime.now()) ?? 0;
    });

    if (timeOffList?.isEmpty == true) {
      return StateView(
        icon: Assets.icNoData,
        title: 'timeOffJourney_timeOffScreen_title'.tr(),
        message: 'timeOffJourney_timeOffScreen_noData'.tr(),
      );
    }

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
