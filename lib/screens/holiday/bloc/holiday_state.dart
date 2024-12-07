import 'package:kernel_camp/data/entity/model/holiday.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class HolidayState {}

class HolidayInitialState extends HolidayState {}

class HolidayLoadingState extends HolidayState {}

class HolidayResultState extends HolidayState {
  final List<Holiday> holidays;

  HolidayResultState({
    required this.holidays,
  });
}

class HolidayErrorState extends HolidayState {
  final String message;
  final ErrorCause? error;

  HolidayErrorState({
    required this.message,
    required this.error,
  });
}
