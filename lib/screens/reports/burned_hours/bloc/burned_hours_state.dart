import 'package:kernel_camp/data/service/model/call_result.dart';

import '../../../../data/entity/model/active_project_timesheet.dart';

sealed class BurnedHoursState {}

class BurnedHoursInitialState extends BurnedHoursState {}

class BurnedHoursLoadingState extends BurnedHoursState {}

class BurnedHoursResultState extends BurnedHoursState {
  final List<ActiveProjectTimeSheet> reports;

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
