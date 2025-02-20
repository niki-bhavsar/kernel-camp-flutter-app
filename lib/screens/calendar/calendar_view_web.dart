import 'package:cell_calendar/cell_calendar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/screens/calendar/state/calendar_state.dart';
import 'package:kernel_camp/screens/calendar/widget/calendar_state_view.dart';
import 'package:kernel_camp/screens/calendar/widget/calendar_web_filter_page.dart';
import 'calendar_bloc.dart';

class CalendarViewWeb extends StatelessWidget {
  const CalendarViewWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('calendarScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
      ),
      body: BlocConsumer<CalendarBloc, CalendarState>(
        listener: (context, state) {
          if (state is CalendarErrorState && state.error?.isAuthError() == true) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is CalendarResultState) {
            return _CalendarView(state);
          } else {
            return CalendarStateView(state: state, selectedDay: DateTime.now());
          }
        },
      ),
    );
  }
}

class _CalendarView extends StatelessWidget {
  final CalendarState state;
  const _CalendarView(this.state);

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<CalendarBloc>();
    final cellCalendarPageController = CellCalendarPageController();
    return CellCalendar(
      cellCalendarPageController: cellCalendarPageController,
      events: bloc.eventsArray,
      daysOfTheWeekBuilder: (dayIndex) {
        final labels = ["SUN", "MON", "TUE", "WED", "THU", "FRI", "SAT"];
        return Padding(
          padding: const EdgeInsets.only(bottom: 4.0),
          child: Text(
            labels[dayIndex],
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Theme.of(context).colorScheme.inverseSurface, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        );
      },
      monthYearLabelBuilder: (datetime) {
        return CalendarWebFilterPage(
          datetime: datetime!,
          cellCalendarPageController: cellCalendarPageController,
        );
      },
      onPageChanged: (firstDate, lastDate) {},
    );
  }
}
