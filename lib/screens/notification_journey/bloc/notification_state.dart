class NotificationState {}

class NotificationInitialState extends NotificationState {}

class NotificationLoadingState extends NotificationState {}

class NotificationResultState extends NotificationState {
  NotificationResultState();
}

class NotificationErrorState extends NotificationState {
  final String error;
  final bool isAuthError;

  NotificationErrorState({
    required this.error,
    required this.isAuthError,
  });
}
