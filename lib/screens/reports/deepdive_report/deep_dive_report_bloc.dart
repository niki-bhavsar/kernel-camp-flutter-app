import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';
import '../../../data/entity/active_project_timesheet_list_entity.dart';
import '../../../data/repository/report_repository.dart';
import 'bloc/deep_dive_report_event.dart';
import 'bloc/deep_dive_report_state.dart';

class DeepDiveReportBloc extends Bloc<DeepDiveReportEvent, DeepDiveReportState> {
  final ReportRepository reportRepository;
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();

  DeepDiveReportBloc({required this.reportRepository}) : super(DeepDiveReportInitialState()) {
    on<DeepDiveReportFetchEvent>(_handleFetchTimeTrackerReportCardEvent);
  }

  _handleFetchTimeTrackerReportCardEvent(
    DeepDiveReportFetchEvent event,
    Emitter<DeepDiveReportState> emit,
  ) async {
    emit(DeepDiveReportLoadingState());
    startDate = event.startDate;
    endDate = event.endDate;
    startDatePickerController.text = IntlUtil.formatTimeReport(event.startDate) ?? "";
    endDatePickerController.text = IntlUtil.formatTimeReport(event.endDate) ?? "";

    final result = await reportRepository.getTimeSheetByActiveProjects(
        IntlUtil.formatTimeReport(event.startDate) ?? "",
        IntlUtil.formatTimeReport(event.endDate) ?? "");

    if (result is Failure<ActiveProjectTimesheetListEntity>) {
      final error = DeepDiveReportErrorState(
        error: result.message,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<ActiveProjectTimesheetListEntity>) {
      final reportList = result.data.activeProjectTimeSheetList.toList();
      emit(DeepDiveReportResultState(activeProjectTimeSheets: reportList));
    }
  }
}
