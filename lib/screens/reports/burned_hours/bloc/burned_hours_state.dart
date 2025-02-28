import 'package:kernel_camp/data/entity/model/active_client_timesheet.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class BurnedHoursState {}

class BurnedHoursInitialState extends BurnedHoursState {}

class BurnedHoursLoadingState extends BurnedHoursState {}

class BurnedHoursResultState extends BurnedHoursState {
  final List<ActiveClientTimesheet> reports;

  BurnedHoursResultState({required this.reports});
}

class BurnedHoursErrorState extends BurnedHoursState {
  final String message;
  final ErrorCause? error;

  BurnedHoursErrorState({
    required this.message,
    required this.error,
  });
}
