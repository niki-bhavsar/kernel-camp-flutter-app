import 'package:kernel_camp/data/entity/model/time_off_request.dart';

sealed class TimeOffRequestState {}

class TimeOffRequestInitialState extends TimeOffRequestState {}

class TimeOffRequestLoadingState extends TimeOffRequestState {}

class TimeOffRequestResultState extends TimeOffRequestState {
  final List<TimeOffRequest> timeOffRequests;
  TimeOffRequestResultState({
    required this.timeOffRequests,
  });
}

class TimeOffRequestErrorState extends TimeOffRequestState {
  final String error;
  final bool isAuthError;

  TimeOffRequestErrorState({
    required this.error,
    required this.isAuthError,
  });
}
