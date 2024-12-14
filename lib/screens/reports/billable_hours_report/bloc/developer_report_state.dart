import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class DeveloperReportState {}

class DeveloperReportInitialState extends DeveloperReportState {}

class DeveloperReportLoadingState extends DeveloperReportState {}

class DeveloperReportResultState extends DeveloperReportState {
  final List<BillableHoursByDeveloper> reports;

  DeveloperReportResultState({
    required this.reports,
  });
}

class DeveloperReportErrorState extends DeveloperReportState {
  final String message;
  final ErrorCause? error;

  DeveloperReportErrorState({
    required this.message,
    required this.error,
  });
}
