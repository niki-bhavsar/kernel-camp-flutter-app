import 'package:kernel_camp/data/entity/time_off_list_entity.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class TimeOffTrackerState {}

class TimeOffTrackerInitialState extends TimeOffTrackerState {}

class TimeOffTrackerLoadingState extends TimeOffTrackerState {}

class TimeOffTrackerResultState extends TimeOffTrackerState {
  final TimeOffListEntity timeOffList;

  TimeOffTrackerResultState({
    required this.timeOffList,
  });
}

class TimeOffTrackerErrorState extends TimeOffTrackerState {
  final String message;
  final ErrorCause? error;

  TimeOffTrackerErrorState({
    required this.message,
    required this.error,
  });
}
