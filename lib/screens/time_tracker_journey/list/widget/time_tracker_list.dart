import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/screens/time_tracker_journey/list/time_tracker_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:sticky_headers/sticky_headers/widget.dart';

import 'time_tracker_card.dart';

class TimeTrackerList extends StatelessWidget {
  const TimeTrackerList({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<TimeTrackerBloc>();
    var timeCardDates = bloc.timeCards.keys.toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.only(left: 20),
          child: SelectedFilter(),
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
              for (var card in timeCards) {
                total += card.taskHours;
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
                  ),
                ),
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
            },
          ),
        )
      ],
    );
  }
}

class SelectedFilter extends StatelessWidget {
  const SelectedFilter({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    List<Widget> filterWidgets = [];
    final bloc = context.read<TimeTrackerBloc>();
    final filter = bloc.filter;
    if (filter.startDate != null) {
      filterWidgets.add(_inputChip(
        context,
        value: IntlUtil.convertDateToSting(filter.startDate) ?? "",
        onDelete: () {
          filter.startDate = null;
          bloc.setFilter(filter);
        },
      ));
    }
    if (filter.endDate != null) {
      filterWidgets.add(_inputChip(
        context,
        value: IntlUtil.convertDateToSting(filter.endDate) ?? "",
        onDelete: () {
          filter.endDate = null;
          bloc.setFilter(filter);
        },
      ));
    }
    if (filter.project != null) {
      filterWidgets.add(_inputChip(
        context,
        value: filter.project?.projectName ?? "",
        onDelete: () {
          filter.project = null;
          bloc.setFilter(filter);
        },
      ));
    }

    if (filter.contact != null &&
        filter.contact?.id != GetIt.instance.get<SessionPref>().getUserId()) {
      filterWidgets.add(_inputChip(
        context,
        value: filter.contact?.fullName() ?? "",
        onDelete: () {
          filter.resetContact();
          bloc.setFilter(filter);
        },
      ));
    }

    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 10,
      children: filterWidgets,
    );
  }

  InputChip _inputChip(
    BuildContext context, {
    required String value,
    required VoidCallback? onDelete,
  }) {
    return InputChip(
      label: Text(TextUtil.unescape(value)),
      labelStyle: Theme.of(context).textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w400,
            color: Theme.of(context).colorScheme.primary,
          ),
      deleteIcon: SvgPicture.asset(
        Assets.icDelete,
        width: 16,
        height: 16,
      ),
      onDeleted: onDelete,
    );
  }
}
