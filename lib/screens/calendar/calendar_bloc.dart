import 'package:cell_calendar/cell_calendar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/calendar_holiday_list_entity.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:table_calendar/table_calendar.dart';
import '../../data/entity/model/calendar_event.dart';
import 'state/calendar_state.dart';

class CalendarBloc extends Cubit<CalendarState> {
  final DashboardRepository dashboardRepository;
  List<CalendarEventData> events = [];
  List<CalendarEventData> eventsData = [];
  Map<String, bool> appliedFilter = {};
  CalendarFormat calendarFormat = CalendarFormat.month;
  DateTime focusedDay = DateTime.now();
  DateTime? selectedDay;
  List<CalendarEventData> selectedEvents = [];
//Fow Web view
  List<CalendarEvent> eventsArray = [];
  List<CalendarEvent> eventDataArray = [];

  CalendarBloc({
    required this.dashboardRepository,
  }) : super(CalendarInitialState());

  fetchCalendarEvent() async {
    emit(CalendarLoadingState());

    final result = await dashboardRepository.getCalendarEvents("", "");
    if (result is Failure<CalendarEventListEntity>) {
      final error = CalendarErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<CalendarEventListEntity>) {
      final data = result.data.eventList.toList();
      appliedFilter["isAnniversary"] = true;
      appliedFilter["isBirthday"] = true;
      appliedFilter["isHoliday"] = true;
      appliedFilter["isLeave"] = true;

      eventsArray.clear();
      var eventTextStyle = TextStyle(
        fontSize: 9,
        color: Colors.black,
      );
      for (CalendarEventData eventData in data) {
        String hexColor = eventData.backgroundColor ?? "";
        Color bgColor = Color(int.parse(hexColor.substring(1, 7), radix: 16) + 0xFF000000);
        var event = CalendarEvent(
          eventName: eventData.title ?? "",
          eventDate: eventData.eventDate,
          eventBackgroundColor: bgColor,
          eventTextStyle: eventTextStyle,
          eventID: eventData.eventType,
        );
        eventsArray.add(event);
        eventDataArray.add(event);
      }

      events.clear();
      events.addAll(data);
      eventsData.clear();
      eventsData.addAll(data);
      getSelectedDayEvents(focusedDay);

      emit(CalendarResultState());
    }
  }

  filterCalendarData() async {
    emit(CalendarLoadingState());
    List<CalendarEventData> filteredEventDataList = [];
    List<CalendarEvent> filteredEventList = [];

    if (appliedFilter.isEmpty) {
      filteredEventDataList.addAll(eventsData);
    }
    if (appliedFilter["isAnniversary"] == true) {
      filteredEventDataList
          .addAll(eventsData.where((event) => event.eventType == "anniversary").toList());
      filteredEventList
          .addAll(eventDataArray.where((event) => event.eventID == "anniversary").toList());
    }
    if (appliedFilter["isBirthday"] == true) {
      filteredEventDataList
          .addAll(eventsData.where((event) => event.eventType == "birthday").toList());
      filteredEventList
          .addAll(eventDataArray.where((event) => event.eventID == "birthday").toList());
    }
    if (appliedFilter["isHoliday"] == true) {
      filteredEventDataList
          .addAll(eventsData.where((event) => event.eventType == "holiday").toList());
      filteredEventList
          .addAll(eventDataArray.where((event) => event.eventID == "holiday").toList());
    }
    if (appliedFilter["isLeave"] == true) {
      filteredEventDataList
          .addAll(eventsData.where((event) => event.eventType == "Leave").toList());
      filteredEventList.addAll(eventDataArray.where((event) => event.eventID == "Leave").toList());
    }
    events.clear();
    events.addAll(filteredEventDataList);
    eventsArray.clear();
    eventsArray.addAll(filteredEventList);
    if (selectedDay == null) {
      getSelectedDayEvents(focusedDay);
    } else {
      getSelectedDayEvents(selectedDay!);
    }
    emit(CalendarResultState());
  }

  void setFilter(Map<String, bool> filter) {
    appliedFilter = filter;
    filterCalendarData();
  }

  List<CalendarEventData> getEventsForDay(DateTime day) {
    return events.where((event) => isSameDay(event.eventDate, day)).toList();
  }

  getSelectedDayEvents(DateTime day) {
    selectedEvents = events.where((event) => isSameDay(event.eventDate, day)).toList();
    emit(CalendarResultState());
  }
}
