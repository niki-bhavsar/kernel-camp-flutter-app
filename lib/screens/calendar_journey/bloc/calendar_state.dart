
import 'package:kernel_camp/data/entity/model/calendar_event.dart';

sealed class CalendarState {}

class CalendarInitialState extends CalendarState {}

class CalendarLoadingState extends CalendarState {}

class CalendarResultState extends CalendarState {
  final List<CalendarEvent> events;

  CalendarResultState({
    required this.events,
  });
}

class CalendarErrorState extends CalendarState {
  final String error;
  final bool isAuthError;

  CalendarErrorState({
    required this.error,
    required this.isAuthError,
  });
}
