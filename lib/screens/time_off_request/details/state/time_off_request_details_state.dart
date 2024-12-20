sealed class TimeOffRequestDetailsState {}

class TimeOffRequestDetailsInitialState extends TimeOffRequestDetailsState {}

class TimeOffRequestDetailsLoadingState extends TimeOffRequestDetailsState {}

class TimeOffRequestDetailsResultState extends TimeOffRequestDetailsState {
  final bool isApproved;
  TimeOffRequestDetailsResultState({
    required this.isApproved,
  });
}

class TimeOffRequestDetailsErrorState extends TimeOffRequestDetailsState {
  final String error;
  final bool isAuthError;

  TimeOffRequestDetailsErrorState({
    required this.error,
    required this.isAuthError,
  });
}
