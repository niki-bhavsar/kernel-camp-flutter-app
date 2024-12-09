import 'package:kernel_camp/data/entity/model/active_project_report.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class ProjectReportState {}

class ProjectReportInitialState extends ProjectReportState {}

class ProjectReportLoadingState extends ProjectReportState {}

class ProjectReportResultState extends ProjectReportState {
  final List<ActiveProjectReport> reports;

  ProjectReportResultState({
    required this.reports,
  });
}

class ProjectReportErrorState extends ProjectReportState {
  final String message;
  final ErrorCause? error;

  ProjectReportErrorState({
    required this.message,
    required this.error,
  });
}
