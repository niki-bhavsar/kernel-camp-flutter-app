import 'package:cell_calendar/cell_calendar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../calendar_bloc.dart';

class CalendarWebFilterPage extends StatelessWidget {
  final DateTime datetime;
  final CellCalendarPageController cellCalendarPageController;

  const CalendarWebFilterPage({
    required this.datetime,
    required this.cellCalendarPageController,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<CalendarBloc>();
    final year = datetime.year.toString();
    final month = datetime.month.monthName;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: Row(
        children: [
          const SizedBox(width: 16),
          IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.chevron_left),
            onPressed: () {
              cellCalendarPageController.jumpToDate(DateTime(datetime.year, datetime.month - 1, 1));
            },
          ),
          Text(
            "$month  $year",
            style: Theme.of(context)
                .textTheme
                .headlineLarge
                ?.copyWith(color: Theme.of(context).colorScheme.inverseSurface),
            textAlign: TextAlign.center,
          ),
          IconButton(
            padding: EdgeInsets.zero,
            icon: const Icon(Icons.chevron_right),
            onPressed: () {
              cellCalendarPageController.jumpToDate(DateTime(datetime.year, datetime.month + 1, 1));
            },
          ),
          Spacer(),
          Row(
            children: [
              Row(
                children: [
                  Checkbox(
                    value: bloc.appliedFilter["isAnniversary"] ?? false,
                    onChanged: (bool? value) {
                      bloc.appliedFilter["isAnniversary"] = value!;
                      if (value == false) {
                        bloc.appliedFilter.remove("isAnniversary");
                      }
                      bloc.setFilter(bloc.appliedFilter);
                    },
                  ),
                  Text(
                    'calendarScreen_anniversary'.tr(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                    value: bloc.appliedFilter["isBirthday"] ?? false,
                    onChanged: (bool? value) {
                      bloc.appliedFilter["isBirthday"] = value!;
                      if (value == false) {
                        bloc.appliedFilter.remove("isBirthday");
                      }
                      bloc.setFilter(bloc.appliedFilter);
                    },
                  ),
                  Text(
                    'calendarScreen_birthday'.tr(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                    value: bloc.appliedFilter["isHoliday"] ?? false,
                    onChanged: (bool? value) {
                      bloc.appliedFilter["isHoliday"] = value!;
                      if (value == false) {
                        bloc.appliedFilter.remove("isHoliday");
                      }
                      bloc.setFilter(bloc.appliedFilter);
                    },
                  ),
                  Text(
                    'calendarScreen_holiday'.tr(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
              Row(
                children: [
                  Checkbox(
                    value: bloc.appliedFilter["isLeave"] ?? false,
                    onChanged: (bool? value) {
                      bloc.appliedFilter["isLeave"] = value!;
                      if (value == false) {
                        bloc.appliedFilter.remove("isLeave");
                      }
                      bloc.setFilter(bloc.appliedFilter);
                    },
                  ),
                  Text(
                    'calendarScreen_leave'.tr(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
