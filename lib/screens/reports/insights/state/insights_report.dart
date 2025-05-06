import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';

class InsightsReport {
  final String icon;
  final String label;
  final String value;
  final InsightsReportType type;
  final DateRange dateRange;

  InsightsReport({
    required this.icon,
    required this.label,
    required this.value,
    required this.type,
    required this.dateRange,
  });
}

enum InsightsReportType {
  missingHours,
  billableHours,
  burnedHours,
  deepDiveHours,
  projectHours,
  clientHours,
  leaveReport,
}
