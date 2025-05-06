import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/model/active_project_report.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../../../data/entity/project_timesheet_entity.dart';
import '../../../data/repository/report_repository.dart';
import 'bloc/project_report_state.dart';

class ProjectReportBloc extends Cubit<ProjectReportState> {
  final ReportRepository reportRepository;
  final String projectId;
  DateRange dateRange;
  List<ActiveProjectReport> reports = [];

  ProjectReportBloc({
    required this.reportRepository,
    required this.projectId,
    required this.dateRange,
  }) : super(ProjectReportInitialState());

  fetchReport() async {
    emit(ProjectReportLoadingState());
    final startDate = IntlUtil.convertDateToSting(dateRange.start) ?? "";
    final endDate = IntlUtil.convertDateToSting(dateRange.end) ?? "";

    final result = await reportRepository.getTimeSheetByProjectHours(
      startDate,
      endDate,
      projectId,
    );

    if (result is Failure<ProjectTimesheetEntity>) {
      final error = ProjectReportErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<ProjectTimesheetEntity>) {
      final report = result.data.projectTimeSheet;
      reports = report.reports;
      emit(ProjectReportResultState(reports: report.reports));
    }
  }
}
