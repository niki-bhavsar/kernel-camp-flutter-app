
import 'package:kernel_camp/data/entity/model/project_timesheet.dart';

sealed class ProjectReportState {}

class ProjectReportInitialState extends ProjectReportState {}

class ProjectReportLoadingState extends ProjectReportState {}

class ProjectReportResultState extends ProjectReportState {
  final ProjectTimeSheet projectTimeSheet;

  ProjectReportResultState({required this.projectTimeSheet});
}

class ProjectReportErrorState extends ProjectReportState {
  final String error;
  final bool isAuthError;

  ProjectReportErrorState({
    required this.error,
    required this.isAuthError,
  });
}
