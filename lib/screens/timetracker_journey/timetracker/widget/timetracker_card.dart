import 'package:flutter/material.dart';
import '../../../../data/entity/model/time_card.dart';
import '../../../../util/text_util.dart';

class TimeTrackerCard extends StatelessWidget {
  final TimeCard timeCard;

  const TimeTrackerCard({super.key, required this.timeCard});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 0,
      child: ListTile(
        tileColor: Theme.of(context).colorScheme.onInverseSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          TextUtil.unescape(timeCard.prjName ?? ""),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        subtitle: Text(
          TextUtil.unescape(timeCard.taskTitle ?? ""),
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
                color: Theme.of(context).colorScheme.inverseSurface,
              ),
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
        onTap: () {
          /*if (timeCard.projectId != "330" && timeCard.clientId != "321") {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AddTimeCardPage(timeCard: timeCard),
              ),
            );
          }*/
        },
      ),
    );
  }
}
