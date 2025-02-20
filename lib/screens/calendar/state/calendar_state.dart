import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class CalendarState {}

class CalendarInitialState extends CalendarState {}

class CalendarLoadingState extends CalendarState {}

class CalendarResultState extends CalendarState {}

class CalendarErrorState extends CalendarState {
  final String message;
  final ErrorCause? error;

  CalendarErrorState({
    required this.message,
    required this.error,
  });
}
