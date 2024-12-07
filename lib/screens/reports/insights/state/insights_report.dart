class InsightsReport {
  final String icon;
  final String label;
  final String value;
  final InsightsReportType type;

  InsightsReport({
    required this.icon,
    required this.label,
    required this.value,
    required this.type,
  });
}

enum InsightsReportType {
  missingHours,
  billableHours,
  burnedHours,
  deepDiveHours,
  projectHours,
}
