import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker/widget/timetracker_card.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';

import '../../../../data/entity/model/project.dart';
import '../../../../theme/assets.dart';
import '../../../../util/text_util.dart';
import '../bloc/timetracker_event.dart';
import '../timetracker_bloc.dart';

class TimeTrackerList extends StatelessWidget {
  final Map<String, String> filter;
  final Project selectedProject;

  const TimeTrackerList({super.key, required this.filter, required this.selectedProject});

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<TimetrackerBloc>();
    var timeCardDates = bloc.timeCards.keys.toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          padding: const EdgeInsets.only(left: 20),
          child: SelectedFilter(filter: filter),
        ),
        Expanded(
          child: ListView.builder(
              itemCount: timeCardDates.length,
              shrinkWrap: true,
              padding: const EdgeInsets.only(bottom: 72),
              itemBuilder: (BuildContext context, int index) {
                final date = timeCardDates[index];
                final timeCards = bloc.timeCards[date] ?? [];
                double total = 0;
                for (var timecard in timeCards) {
                  total += timecard.taskHours;
                }
                return StickyHeader(
                  header: Container(
                      padding: const EdgeInsets.all(16.0),
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: <Widget>[
                          Text(
                            date,
                            textAlign: TextAlign.left,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                                ),
                          ),
                          const Spacer(),
                          Text(
                            total.toString(),
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: Theme.of(context).colorScheme.onPrimaryContainer,
                                ),
                          ),
                        ],
                      )),
                  content: ListView.builder(
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemCount: timeCards.length,
                    itemBuilder: (BuildContext context, int index) {
                      return TimeTrackerCard(
                        timeCard: timeCards[index],
                      );
                    },
                  ),
                );
              }),
        )
      ],
    );
  }
}

class SelectedFilter extends StatelessWidget {
  final Map<String, String> filter;

  const SelectedFilter({
    required this.filter,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    String projectName = filter["project_name"] ?? "";
    filter.remove("project_name");
    return Wrap(
        alignment: WrapAlignment.start,
        spacing: 10,
        children: filter.entries.map((item) {
          String value = item.value;
          if (item.key == "project_id") {
            value = projectName;
          }
          return InputChip(
            label: Text(TextUtil.unescape(value)),
            labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w400, color: Theme.of(context).colorScheme.primary),
            deleteIcon: SvgPicture.asset(
              Assets.icDelete,
              width: 16,
              height: 16,
            ),
            onDeleted: () {
              filter.remove(item.key);
              context.read<TimetrackerBloc>().add(TimetrackerFetchEvent(filters: filter));
            },
          );
        }).toList());
  }
}
