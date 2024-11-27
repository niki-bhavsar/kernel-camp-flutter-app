sealed class DeveloperReportEvent {}

class DeveloperReportFetchEvent extends DeveloperReportEvent {
  final DateTime startDate;
  final DateTime endDate;

  DeveloperReportFetchEvent({required this.startDate, required this.endDate});
}
