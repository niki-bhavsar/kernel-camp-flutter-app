import 'package:kernel_camp/data/entity/model/active_client_timesheet.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class ClientReportState {}

class ClientReportInitialState extends ClientReportState {}

class ClientReportLoadingState extends ClientReportState {}

class ClientReportResultState extends ClientReportState {
  final List<ActiveClientTimesheet> reports;

  ClientReportResultState({required this.reports});
}

class ClientReportErrorState extends ClientReportState {
  final String message;
  final ErrorCause? error;

  ClientReportErrorState({
    required this.message,
    required this.error,
  });
}
