import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class TimeTrackerState {}

class TimeTrackerInitialState extends TimeTrackerState {}

class TimeTrackerLoadingState extends TimeTrackerState {}

class TimeTrackerResultState extends TimeTrackerState {}

class TimeTrackerErrorState extends TimeTrackerState {
  final String message;
  final ErrorCause? error;

  TimeTrackerErrorState({
    required this.message,
    required this.error,
  });
}
