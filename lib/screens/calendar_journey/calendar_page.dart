import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/screens/calendar_journey/bloc/calendar_events.dart';
import 'package:kernel_camp/screens/calendar_journey/bloc/calendar_state.dart';
import 'package:kernel_camp/screens/calendar_journey/calendar_bloc.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../data/entity/model/calendar_event.dart';
import '../../widget/progress.dart';
import '../../widget/state_view.dart';
import 'calendar_list_page.dart';

class CalendarPage extends StatelessWidget {
  const CalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CalendarBloc(
        dashboardRepository: GetIt.instance.get<DashboardRepository>(),
      )..add(CalendarFetchEvent()),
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
        title: Text('calendarJourney_calendarScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
      ),
      body: BlocConsumer<CalendarBloc, CalendarState>(
        listener: (context, state) {
          if (state is CalendarErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is CalendarResultState) {
            return _CalendarView(state.events);
          } else if (state is CalendarErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              message: state.error,
              action: 'tryAgain_button_title'.tr(),
              onAction: () {
                context.read<CalendarBloc>().add(CalendarFetchEvent());
              },
            );
          }
          return ProgressView(
            isLoading: state is CalendarLoadingState,
            child: const SizedBox(),
          );
        },
      ),
    );
  }
}

class _CalendarView extends StatefulWidget {
  final List<CalendarEvent> eventsArray;

  const _CalendarView(this.eventsArray);

  @override
  State<_CalendarView> createState() => _CalendarViewState();
}

class _CalendarViewState extends State<_CalendarView> {
  CalendarFormat _calendarFormat = CalendarFormat.month;
  DateTime _focusedDay = DateTime.now();
  DateTime? _selectedDay;
  DateTime currentDate = DateTime.now();
  late final ValueNotifier<List<CalendarEvent>> _selectedEvents;

  @override
  void initState() {
    super.initState();
    _selectedDay = _focusedDay;
    _selectedEvents = ValueNotifier(_getEventsForDay(_selectedDay!));
  }

  @override
  void dispose() {
    _selectedEvents.dispose();
    super.dispose();
  }

  List<CalendarEvent> _getEventsForDay(DateTime day) {
    return widget.eventsArray.where((event) => isSameDay(event.eventDate, day)).toList();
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
                });
                _selectedEvents.value = _getEventsForDay(selectedDay);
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
          const SizedBox(height: 10.0),
          CalendarListPage(selectedEvents: _selectedEvents),
        ],
      ),
    );
  }
}
