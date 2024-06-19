import 'package:kernel_camp/data/entity/time_off_list_entity.dart';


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
  final String error;
  final bool isAuthError;

  TimeOffTrackerErrorState({
    required this.error,
    required this.isAuthError,
  });
}
