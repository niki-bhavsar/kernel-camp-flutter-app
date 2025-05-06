import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class LeaveReportState {}

class LeaveReportInitialState extends LeaveReportState {}

class LeaveReportLoadingState extends LeaveReportState {}

class LeaveReportResultState extends LeaveReportState {
  final List<LeaveInfo> reports;

  LeaveReportResultState({
    required this.reports,
  });
}

class LeaveReportErrorState extends LeaveReportState {
  final String message;
  final ErrorCause? error;

  LeaveReportErrorState({
    required this.message,
    required this.error,
  });
}
