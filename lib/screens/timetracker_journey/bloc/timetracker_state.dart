sealed class TimetrackerState {}

class TimetrackerInitialState extends TimetrackerState {}

class TimetrackerLoadingState extends TimetrackerState {}

class TimetrackerResultState extends TimetrackerState {
  TimetrackerResultState();
}

class TimetrackerErrorState extends TimetrackerState {
  final String error;
  final bool isAuthError;

  TimetrackerErrorState({
    required this.error,
    required this.isAuthError,
  });
}
