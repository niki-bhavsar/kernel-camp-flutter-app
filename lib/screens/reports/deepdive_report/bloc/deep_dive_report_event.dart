sealed class DeepDiveReportEvent {}

class DeepDiveReportFetchEvent extends DeepDiveReportEvent {
  final DateTime startDate;
  final DateTime endDate;

  DeepDiveReportFetchEvent({required this.startDate, required this.endDate});
}
