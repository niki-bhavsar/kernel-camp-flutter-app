import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/active_project_timesheet_list_entity.dart';
import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/data/entity/leave_report_entity.dart';
import 'package:kernel_camp/data/entity/missing_hours_by_developer.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/screens/reports/insights/state/insights_report.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../../../data/entity/active_client_timesheet_list_entity.dart';
import 'state/insights_state.dart';

class InsightsBloc extends Cubit<InsightsState> {
  final ReportRepository reportRepository;
  final ContactRepository contactRepository;
  late DateRange dateRange;

  InsightsBloc({required this.reportRepository, required this.contactRepository})
      : super(InsightsInitialState()) {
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
    final missingHoursReportAwait = _fetchMissingHours(startDate, endDate);

    final billableHoursReportAwait = _fetchBillableHours(startDate, endDate);

    final burnedHoursReportAwait = _fetchBurnedHours(startDate, endDate);

    final clientHoursReportAwait = _fetchClientReport(
      startDate,
      endDate,
      InsightsReportType.clientHours,
    );

    final projectHoursReportAwait = _fetchProjectReport(
      startDate,
      endDate,
      InsightsReportType.projectHours,
    );

    DateTime now = DateTime.now();
    DateTime lastWeekStart = now.subtract(Duration(days: now.weekday + 6));
    DateTime lastWeekEnd = lastWeekStart.add(Duration(days: 6));
    final deepDiverHoursAwait = _fetchProjectReport(
      lastWeekStart,
      lastWeekEnd,
      InsightsReportType.deepDiveHours,
    );

    final startOfYear = DateTime(now.year, 1, 1);
    final endOfYear = DateTime(now.year, 12, 31);
    final leaveReportAwait = _fetchLeaveReport(
      startOfYear,
      endOfYear,
      InsightsReportType.leaveReport,
    );

    final results = await Future.wait([
      missingHoursReportAwait,
      billableHoursReportAwait,
      burnedHoursReportAwait,
      clientHoursReportAwait,
      projectHoursReportAwait,
      deepDiverHoursAwait,
      leaveReportAwait,
    ]);

    for (var result in results) {
      if (result != null) {
        reports.add(result);
      }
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

  Future<InsightsReport?> _fetchLeaveReport(
    DateTime startDate,
    DateTime endDate,
    InsightsReportType type,
  ) async {
    final result = await reportRepository.getEmployeeLeaveReport(startDate.year);

    if (result is Success<LeaveReportEntity>) {
      final reportList1 = result.data.values;

      var empIds =
          contactRepository.getCacheVadodaraOfficeContacts().map((e) => e.employeeId).toList();
      var reportList = reportList1
          .where((e) => empIds.contains(e.employeeId) && e.employeeRoleId != "25")
          .toList();

      final availableLeave = reportList.isNotEmpty
          ? reportList
              .map((e) => (e.totalAvailable ?? 0))
              .reduce((a, b) => a + b)
              .toStringAsFixed(2)
          : "0.0";

      final totalLeave = reportList.isNotEmpty
          ? reportList.map((e) => (e.totalLeaves ?? 0)).reduce((a, b) => a + b).toStringAsFixed(2)
          : "0.0";

      return InsightsReport(
        icon: "🏖️",
        label: "Leave Report",
        value: "$availableLeave/$totalLeave",
        type: type,
        dateRange: DateRange(startDate, endDate),
      );
    }

    return null;
  }
}
