import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';
import '../../../data/entity/project_timesheet_entity.dart';
import '../../../data/repository/report_repository.dart';
import 'bloc/project_report_event.dart';
import 'bloc/project_report_state.dart';

class ProjectReportBloc extends Bloc<ProjectReportEvent, ProjectReportState> {
  final ReportRepository reportRepository;
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();

  ProjectReportBloc({required this.reportRepository}) : super(ProjectReportInitialState()) {
    on<ProjectReportFetchEvent>(_handleFetchProjectReportEvent);
  }

  _handleFetchProjectReportEvent(
    ProjectReportFetchEvent event,
    Emitter<ProjectReportState> emit,
  ) async {
    emit(ProjectReportLoadingState());
    startDate = event.startDate;
    endDate = event.endDate;
    startDatePickerController.text = IntlUtil.formatTimeReport(event.startDate) ?? "";
    endDatePickerController.text = IntlUtil.formatTimeReport(event.endDate) ?? "";

    final result = await reportRepository.getTimeSheetByProjectHours(
        IntlUtil.formatTimeReport(event.startDate) ?? "",
        IntlUtil.formatTimeReport(event.endDate) ?? "",
        event.projectId);

    if (result is Failure<ProjectTimesheetEntity>) {
      final error = ProjectReportErrorState(
        error: result.message,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<ProjectTimesheetEntity>) {
      final report = result.data.projectTimeSheet;
      emit(ProjectReportResultState(projectTimeSheet: report));
    }
  }
}
