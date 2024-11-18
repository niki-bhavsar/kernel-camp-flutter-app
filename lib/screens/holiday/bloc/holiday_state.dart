import 'package:kernel_camp/data/entity/model/holiday.dart';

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
  final String error;
  final bool isAuthError;

  HolidayErrorState({
    required this.error,
    required this.isAuthError,
  });
}
