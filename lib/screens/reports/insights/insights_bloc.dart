import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/active_project_timesheet_list_entity.dart';
import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/data/entity/missing_hours_by_developer.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/screens/reports/insights/state/insights_report.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../../../data/entity/active_client_timesheet_list_entity.dart';
import 'state/insights_state.dart';

class InsightsBloc extends Cubit<InsightsState> {
  final ReportRepository reportRepository;
  late DateRange dateRange;

  InsightsBloc({required this.reportRepository}) : super(InsightsInitialState()) {
    DateTime now = DateTime.now();
    DateTime monthStart = DateTime(now.year, now.month, 1);
    DateTime end = now.subtract(const Duration(days: 1));
    dateRange = DateRange(monthStart, end);
  }

  // title: "1200/1500",
  // subtitle: "Billable Hours Report",
  // emoji: "🧾",
  //
  // title: "1200/1500",
  // subtitle: "Burned Hours Report",
  // emoji: "👨‍💻"
  fetchReports() async {
    emit(InsightsLoadingState());

    DateTime startDate = dateRange.start;
    DateTime endDate = dateRange.end;

    final reports = <InsightsReport>[];
    final missingHoursReport = await _fetchMissingHours(startDate, endDate);
    if (missingHoursReport != null) {
      reports.add(missingHoursReport);
    }

    final billableHoursReport = await _fetchBillableHours(startDate, endDate);
    if (billableHoursReport != null) {
      reports.add(billableHoursReport);
    }

    final burnedHours = await _fetchBurnedHours(startDate, endDate);
    if (burnedHours != null) {
      reports.add(burnedHours);
    }

    final clientHours = await _fetchClientReport(
      startDate,
      endDate,
      InsightsReportType.clientHours,
    );
    if (clientHours != null) {
      reports.add(clientHours);
    }

    final projectHours = await _fetchProjectReport(
      startDate,
      endDate,
      InsightsReportType.projectHours,
    );
    if (projectHours != null) {
      reports.add(projectHours);
    }

    DateTime now = DateTime.now();
    DateTime lastWeekStart = now.subtract(Duration(days: now.weekday + 6));
    DateTime lastWeekEnd = lastWeekStart.add(Duration(days: 6));
    final deepDiverHours = await _fetchProjectReport(
      lastWeekStart,
      lastWeekEnd,
      InsightsReportType.deepDiveHours,
    );
    if (deepDiverHours != null) {
      reports.add(deepDiverHours);
    }

    emit(InsightsResultState(reports: reports));
  }

  Future<InsightsReport?> _fetchMissingHours(DateTime startDate, DateTime endDate) async {
    final start = IntlUtil.convertDateToSting(startDate) ?? "";
    final end = IntlUtil.convertDateToSting(endDate) ?? "";
    final result = await reportRepository.getMissingHoursByDeveloper(start, end);
    if (result is Success<MissingHoursByDeveloperEntity>) {
      final reportList = result.data.values.where((e) => e.empRole != "25");

      final missingHoursSum = reportList.isEmpty
          ? "0.00"
          : reportList.map((e) => e.missingHours).reduce((a, b) => a + b).toStringAsFixed(2);

      return InsightsReport(
        icon: "⏱️",
        label: "Missing Hours",
        value: missingHoursSum,
        type: InsightsReportType.missingHours,
        dateRange: DateRange(startDate, endDate),
      );
    }
    return null;
  }

  Future<InsightsReport?> _fetchBillableHours(DateTime startDate, DateTime endDate) async {
    final start = IntlUtil.convertDateToSting(startDate) ?? "";
    final end = IntlUtil.convertDateToSting(endDate) ?? "";
    final result = await reportRepository.getBillableHoursByDeveloper(start, end);
    if (result is Success<BillableHoursByDeveloperEntity>) {
      final reportList = result.data.values.where((e) => e.empRole != "25");

      final billableHours = reportList.isEmpty
          ? "0.00"
          : reportList.map((e) => e.billableHours).reduce((a, b) => a + b).toStringAsFixed(2);

      return InsightsReport(
        icon: "💰️",
        label: "Billable Hours",
        value: billableHours,
        type: InsightsReportType.billableHours,
        dateRange: DateRange(startDate, endDate),
      );
    }
    return null;
  }

  Future<InsightsReport?> _fetchProjectReport(
    DateTime startDate,
    DateTime endDate,
    InsightsReportType type,
  ) async {
    final start = IntlUtil.convertDateToSting(startDate) ?? "";
    final end = IntlUtil.convertDateToSting(endDate) ?? "";
    final result = await reportRepository.getTimeSheetByActiveProjects(start, end);
    if (result is Success<ActiveProjectTimesheetListEntity>) {
      final reportList = result.data.values;

      final loggedHours = reportList.isNotEmpty
          ? reportList.map((e) => e.project.loggedHours).reduce((a, b) => a + b).toStringAsFixed(2)
          : "0.00";

      return InsightsReport(
        icon: type == InsightsReportType.projectHours ? "📈" : "📑",
        label: type == InsightsReportType.projectHours ? "Project Hours" : "DeepDive Hours",
        value: loggedHours,
        type: type,
        dateRange: DateRange(startDate, endDate),
      );
    }

    return null;
  }

  Future<InsightsReport?> _fetchBurnedHours(
    DateTime startDate,
    DateTime endDate,
  ) async {
    final start = IntlUtil.convertDateToSting(startDate) ?? "";
    final end = IntlUtil.convertDateToSting(endDate) ?? "";
    final result = await reportRepository.getTimeSheetByActiveProjects(start, end);
    if (result is Success<ActiveProjectTimesheetListEntity>) {
      final reportList = result.data.values.where((e) => !e.project.projectName.contains("Kernel"));

      final loggedHours = reportList.isEmpty
          ? "0.00"
          : reportList
              .where((e) => !e.project.projectName.contains("Kernel"))
              .map((e) => e.reports
                  .map((e) => (e.billableHours + e.nonBillableHours))
                  .reduce((a, b) => a + b))
              .reduce((a, b) => a + b)
              .toStringAsFixed(2);

      return InsightsReport(
        icon: "🔥",
        label: "Burned Hours",
        value: loggedHours,
        type: InsightsReportType.burnedHours,
        dateRange: DateRange(startDate, endDate),
      );
    }

    return null;
  }

  Future<InsightsReport?> _fetchClientReport(
    DateTime startDate,
    DateTime endDate,
    InsightsReportType type,
  ) async {
    final start = IntlUtil.convertDateToSting(startDate) ?? "";
    final end = IntlUtil.convertDateToSting(endDate) ?? "";
    final result = await reportRepository.getTimeSheetByActiveClients(start, end);
    if (result is Success<ActiveClientTimesheetListEntity>) {
      final reportList = result.data.values;

      final loggedHours = reportList.isNotEmpty
          ? reportList.map((e) => e.client.loggedHours).reduce((a, b) => a + b).toStringAsFixed(2)
          : "0.00";

      return InsightsReport(
        icon: "🧑‍💻",
        label: "Client Report",
        value: loggedHours,
        type: type,
        dateRange: DateRange(startDate, endDate),
      );
    }

    return null;
  }
}
