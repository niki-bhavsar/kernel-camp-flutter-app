
import '../../../../data/entity/model/active_project_timesheet.dart';

sealed class DeepDiveReportState {}

class DeepDiveReportInitialState extends DeepDiveReportState {}

class DeepDiveReportLoadingState extends DeepDiveReportState {}

class DeepDiveReportResultState extends DeepDiveReportState {
  final List<ActiveProjectTimeSheet> activeProjectTimeSheets;

  DeepDiveReportResultState({required this.activeProjectTimeSheets});
}

class DeepDiveReportErrorState extends DeepDiveReportState {
  final String error;
  final bool isAuthError;

  DeepDiveReportErrorState({
    required this.error,
    required this.isAuthError,
  });
}
