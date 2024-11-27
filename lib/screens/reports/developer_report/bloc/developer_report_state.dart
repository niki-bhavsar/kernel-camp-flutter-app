import 'package:kernel_camp/data/entity/model/developer_report.dart';

sealed class DeveloperReportState {}

class DeveloperReportInitialState extends DeveloperReportState {}

class DeveloperReportLoadingState extends DeveloperReportState {}

class DeveloperReportResultState extends DeveloperReportState {
  final List<DeveloperReport> developerReports;

  DeveloperReportResultState({required this.developerReports});
}

class DeveloperReportErrorState extends DeveloperReportState {
  final String error;
  final bool isAuthError;

  DeveloperReportErrorState({
    required this.error,
    required this.isAuthError,
  });
}
