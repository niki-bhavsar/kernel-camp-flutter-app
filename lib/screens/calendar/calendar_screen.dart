import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/calendar_event.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:table_calendar/table_calendar.dart';

import 'calendar_bloc.dart';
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
        child: _CalendarPageScaffold(),
      ),
    );
  }
}

class _CalendarPageScaffold extends StatelessWidget {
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
            return _CalendarView(state.events, state);
          } else {
            return CalendarStateView(state: state, selectedDay: DateTime.now());
          }
        },
      ),
    );
  }
}

class _CalendarView extends StatefulWidget {
  final List<CalendarEvent> events;
  final CalendarState state;

  const _CalendarView(this.events, this.state);

  @override
  State<_CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<_CalendarView> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  DateTime currentDate = DateTime.now();
  List<CalendarEvent> _selectedEvents = [];

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = _getEventsForDay(_focusedDay);
  }

  List<CalendarEvent> _getEventsForDay(DateTime day) {
    return widget.events.where((event) => isSameDay(event.eventDate, day)).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          TableCalendar(
            firstDay: DateTime(currentDate.year - 3, currentDate.month, currentDate.day),
            lastDay: DateTime(currentDate.year + 1, currentDate.month, currentDate.day),
            focusedDay: _focusedDay,
            calendarFormat: _calendarFormat,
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
            eventLoader: _getEventsForDay,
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
              return isSameDay(_selectedDay, day);
            },
            onDaySelected: (selectedDay, focusedDay) {
              if (!isSameDay(_selectedDay, selectedDay)) {
                setState(() {
                  _selectedDay = selectedDay;
                  _focusedDay = focusedDay;
                  _selectedEvents = _getEventsForDay(selectedDay);
                });
              }
            },
            onFormatChanged: (format) {
              if (_calendarFormat != format) {
                setState(() {
                  _calendarFormat = format;
                });
              }
            },
            onPageChanged: (focusedDay) {
              _focusedDay = focusedDay;
            },
          ),
          const SizedBox(height: 24.0),
          if (_selectedEvents.isNotEmpty)
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 1),
                itemCount: _selectedEvents.length,
                itemBuilder: (BuildContext context, int index) {
                  return CalendarCard(event: _selectedEvents[index]);
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(height: 8);
                },
              ),
            ),
          if (_selectedEvents.isEmpty)
            CalendarStateView(
              state: widget.state,
              selectedDay: _focusedDay,
            )
        ],
      ),
    );
  }
}
