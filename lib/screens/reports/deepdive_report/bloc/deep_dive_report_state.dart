import 'package:kernel_camp/data/service/model/call_result.dart';

import '../../../../data/entity/model/active_project_timesheet.dart';

sealed class DeepDiveReportState {}

class DeepDiveReportInitialState extends DeepDiveReportState {}

class DeepDiveReportLoadingState extends DeepDiveReportState {}

class DeepDiveReportResultState extends DeepDiveReportState {
  final List<ActiveProjectTimeSheet> reports;

  DeepDiveReportResultState({required this.reports});
}

class DeepDiveReportErrorState extends DeepDiveReportState {
  final String message;
  final ErrorCause? error;

  DeepDiveReportErrorState({
    required this.message,
    required this.error,
  });
}
