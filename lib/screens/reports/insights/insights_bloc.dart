import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:kernel_camp/data/entity/active_project_timesheet_list_entity.dart';
import 'package:kernel_camp/data/entity/developer_report_list_entity.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/screens/reports/insights/state/insights_report.dart';
import 'package:kernel_camp/util/intl_util.dart';

import 'state/insights_state.dart';

class InsightsBloc extends Cubit<InsightsState> {
  final ReportRepository reportRepository;

  InsightsBloc({required this.reportRepository}) : super(InsightsInitialState());

  // title: "1200/1500",
  // subtitle: "Billable Hours Report",
  // emoji: "🧾",
  //
  // title: "1200/1500",
  // subtitle: "Burned Hours Report",
  // emoji: "👨‍💻"
  fetchReports() async {
    emit(InsightsLoadingState());

    DateTime now = DateTime.now();
    DateTime monthStart = DateTime(now.year, now.month, 1);
    String startDate = IntlUtil.formatTimeReport(monthStart) ?? "";
    String endDate = IntlUtil.formatTimeReport(now) ?? "";

    DateTime lastWeekStart = now.subtract(Duration(days: now.weekday + 6));
    DateTime lastWeekEnd = lastWeekStart.add(Duration(days: 6));

    final reports = <InsightsReport>[];
    final missingHoursReport = await _fetchMissingHours(startDate, endDate);
    if (missingHoursReport != null) {
      reports.add(missingHoursReport);
    }

    final deepDiverHours = await _fetchProjectReport(
      IntlUtil.formatTimeReport(lastWeekStart) ?? "",
      IntlUtil.formatTimeReport(lastWeekEnd) ?? "",
      InsightsReportType.deepDiveHours,
    );
    if (deepDiverHours != null) {
      reports.add(deepDiverHours);
    }

    final projectHours = await _fetchProjectReport(
      startDate,
      endDate,
      InsightsReportType.projectHours,
    );
    if (projectHours != null) {
      reports.add(projectHours);
    }

    emit(InsightsResultState(reports: reports));
  }

  Future<InsightsReport?> _fetchMissingHours(String startDate, String endDate) async {
    final result = await reportRepository.getTimeTrackerByDeveloperHours(startDate, endDate);
    if (result is Success<DeveloperReportListEntity>) {
      final reportList = result.data.developerReportList;
      double missingHoursSum = reportList.fold(
        0.0,
        (sum, e) => sum + double.parse(e.submittedHours ?? "0"),
      );
      double totalHoursSum = reportList.fold(
        0.0,
        (sum, e) => sum + (e.totalHours?.toDouble() ?? 0),
      );

      return InsightsReport(
        icon: "🕵️",
        label: "Missing Hours Reports",
        value: "$missingHoursSum/$totalHoursSum",
        type: InsightsReportType.missingHours,
      );
    }
    return null;
  }

  Future<InsightsReport?> _fetchProjectReport(
      String startDate, String endDate, InsightsReportType type) async {
    final result = await reportRepository.getTimeSheetByActiveProjects(startDate, endDate);
    if (result is Success<ActiveProjectTimesheetListEntity>) {
      final reportList = result.data.activeProjectTimeSheetList;
      double loggedHoursSum = reportList.fold(
        0.0,
        (sum, e) => sum + (double.parse(e.project?.loggedHours ?? "0")),
      );
      final f = NumberFormat("###.00");
      return InsightsReport(
        icon: "📑",
        label: type == InsightsReportType.projectHours ? "Project Report" : "DeepDive Report",
        value: f.format(loggedHoursSum),
        type: type,
      );
    }

    return null;
  }
}
