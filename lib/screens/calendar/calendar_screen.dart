import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/calendar/widget/calendar_filter_input_chip.dart';
import 'package:kernel_camp/screens/calendar/widget/calendar_filter_page.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../widget/app_icon_button.dart';
import 'calendar_bloc.dart';
import 'calendar_view_web.dart';
import 'state/calendar_state.dart';
import 'widget/calendar_card.dart';
import 'widget/calendar_state_view.dart';

class CalendarScreen extends StatelessWidget {
  const CalendarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.calendar.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => CalendarBloc(
        dashboardRepository: context.read<DashboardRepository>(),
      )..fetchCalendarEvent(),
      child: ScaffoldBody(
        child: LayoutBuilder(
          builder: (context, constrains) {
            if (constrains.maxWidth >= 720) {
              return CalendarViewWeb();
            } else {
              return _CalendarPageScaffold();
            }
          },
        ),
      ),
    );
  }
}

class _CalendarPageScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CalendarBloc>();
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('calendarScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
        actions: [
          AppIconButton(
            onPressed: () async {
              final result = await CalendarFilterPage.show(context, bloc.appliedFilter);
              if (result != null) {
                final newFilter = result as Map<String, bool>;
                if (!context.mounted) return;
                bloc.appliedFilter.clear();
                bloc.appliedFilter.addAll(newFilter);
                bloc.filterCalendarData();
              }
            },
            icon: Icons.tune,
          ),
          SizedBox(width: 16),
        ],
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
    DateTime currentDate = DateTime.now();
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (context.read<CalendarBloc>().appliedFilter.isNotEmpty) CalendarFilterInputChip(),
          TableCalendar(
            firstDay: DateTime(currentDate.year - 3, currentDate.month, currentDate.day),
            lastDay: DateTime(currentDate.year + 1, currentDate.month, currentDate.day),
            focusedDay: bloc.focusedDay,
            calendarFormat: bloc.calendarFormat,
            daysOfWeekStyle: DaysOfWeekStyle(
              dowTextFormatter: (date, locale) => DateFormat.E(locale).format(date),
              weekendStyle: TextStyle(
                color: Colors.grey[500],
                fontWeight: FontWeight.w600,
              ),
              weekdayStyle: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.w600,
              ),
            ),
            headerStyle: const HeaderStyle(formatButtonVisible: false, titleCentered: true),
            calendarStyle: CalendarStyle(
              defaultTextStyle: TextStyle(color: Theme.of(context).colorScheme.inverseSurface),
              outsideDaysVisible: false,
              todayTextStyle: const TextStyle(color: Colors.white),
              weekendTextStyle: TextStyle(color: Colors.grey[500]),
              todayDecoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
                shape: BoxShape.circle,
              ),
              selectedDecoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primaryContainer,
                shape: BoxShape.circle,
              ),
              holidayDecoration: BoxDecoration(
                border: Border.fromBorderSide(
                  BorderSide(
                    color: Theme.of(context).colorScheme.error,
                    width: 1,
                  ),
                ),
                shape: BoxShape.circle,
              ),
            ),
            eventLoader: bloc.getEventsForDay,
            calendarBuilders: CalendarBuilders(
              markerBuilder: (BuildContext context, date, events) {
                if (events.isEmpty) return const SizedBox();
                return ListView.builder(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  itemCount: 1,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: const EdgeInsets.only(top: 32),
                      padding: const EdgeInsets.all(1),
                      child: Container(
                        width: 4,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
            selectedDayPredicate: (day) {
              return isSameDay(bloc.selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              if (!isSameDay(bloc.selectedDay, selectedDay)) {
                bloc.selectedDay = selectedDay;
                bloc.focusedDay = focusedDay;
                bloc.getSelectedDayEvents(selectedDay);
              }
            },
            onFormatChanged: (format) {
              if (bloc.calendarFormat != format) {
                bloc.calendarFormat = format;
              }
            },
            onPageChanged: (focusedDay) {
              bloc.focusedDay = focusedDay;
            },
          ),
          const SizedBox(height: 24.0),
          if (bloc.selectedEvents.isNotEmpty)
            Expanded(
              flex: 2,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 1),
                itemCount: bloc.selectedEvents.length,
                itemBuilder: (BuildContext context, int index) {
                  return CalendarCard(event: bloc.selectedEvents[index]);
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(height: 8);
                },
              ),
            ),
          if (bloc.selectedEvents.isEmpty)
            CalendarStateView(
              state: state,
              selectedDay: bloc.focusedDay,
            )
        ],
      ),
    );
  }
}
