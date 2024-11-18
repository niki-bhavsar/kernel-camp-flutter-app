import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/time_off_request.dart';

import 'timeoff_request_card.dart';

class TimeOffRequestList extends StatelessWidget {
  final List<TimeOffRequest> timeOffRequestList;

  const TimeOffRequestList({super.key, required this.timeOffRequestList});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.only(bottom: 72),
        itemCount: timeOffRequestList.length,
        itemBuilder: (BuildContext context, int index) {
          return TimeOffRequestCard(
            timeOffRequest: timeOffRequestList[index],
          );
        },
        separatorBuilder: (context, index) {
          return const SizedBox(height: 1);
        },
      ),
    );
  }
}
