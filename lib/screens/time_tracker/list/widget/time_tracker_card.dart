import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/screens/time_tracker/manage/manage_timecard_page.dart';
import 'package:kernel_camp/util/text_util.dart';

import '../bloc/time_tracker_event.dart';
import '../time_tracker_bloc.dart';

class TimeTrackerCard extends StatelessWidget {
  final TimeCard timeCard;

  const TimeTrackerCard({super.key, required this.timeCard});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        tileColor: Theme.of(context).colorScheme.onInverseSurface,
        onTap: () async {
          bool readOnly = timeCard.tskUserId != context.read<SessionPref>().getUserId();
          await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ManageTimeCardPage(
                timeCard: timeCard,
                readOnly: readOnly,
              ),
            ),
          );
          if (context.mounted && !readOnly) {
            context.read<TimeTrackerBloc>().add(TimeTrackerFetchEvent());
          }
        },
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          TextUtil.unescape(timeCard.prjName ?? ""),
          maxLines: 1,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              TextUtil.unescape(timeCard.taskTitle ?? ""),
              maxLines: 1,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.inverseSurface,
                  ),
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              TextUtil.unescape(timeCard.taskDescription ?? ""),
              maxLines: 2,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w400,
                    color: Theme.of(context).colorScheme.inverseSurface,
                  ),
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        leading: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.surface, width: 1),
            color: Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Text(
                "${timeCard.taskHours.toString()}\nhours",
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.inverseSurface,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
