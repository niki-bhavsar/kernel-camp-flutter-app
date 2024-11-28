sealed class ProjectReportEvent {}

class ProjectReportFetchEvent extends ProjectReportEvent {
  final DateTime startDate;
  final DateTime endDate;
  final String projectId;

  ProjectReportFetchEvent({
    required this.startDate,
    required this.endDate,
    required this.projectId
  });
}
