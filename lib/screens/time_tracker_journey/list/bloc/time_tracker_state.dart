sealed class TimeTrackerState {}

class TimeTrackerInitialState extends TimeTrackerState {}

class TimeTrackerLoadingState extends TimeTrackerState {}

class TimeTrackerResultState extends TimeTrackerState {}

class TimeTrackerErrorState extends TimeTrackerState {
  final String error;
  final bool isAuthError;

  TimeTrackerErrorState({
    required this.error,
    required this.isAuthError,
  });
}
