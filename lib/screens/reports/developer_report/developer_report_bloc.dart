import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';
import '../../../data/entity/developer_report_list_entity.dart';
import '../../../data/repository/report_repository.dart';
import 'bloc/developer_report_event.dart';
import 'bloc/developer_report_state.dart';

class DeveloperReportBloc extends Bloc<DeveloperReportEvent, DeveloperReportState> {
  final ReportRepository reportRepository;
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();

  DeveloperReportBloc({required this.reportRepository}) : super(DeveloperReportInitialState()) {
    on<DeveloperReportFetchEvent>(_handleFetchDeveloperReportEvent);
  }

  _handleFetchDeveloperReportEvent(
    DeveloperReportFetchEvent event,
    Emitter<DeveloperReportState> emit,
  ) async {
    emit(DeveloperReportLoadingState());
    startDate = event.startDate;
    endDate = event.endDate;
    startDatePickerController.text = IntlUtil.formatTimeReport(event.startDate) ?? "";
    endDatePickerController.text = IntlUtil.formatTimeReport(event.endDate) ?? "";

    final result = await reportRepository.getTimeTrackerByDeveloperHours(
        IntlUtil.formatTimeReport(event.startDate) ?? "",
        IntlUtil.formatTimeReport(event.endDate) ?? "");

    if (result is Failure<DeveloperReportListEntity>) {
      final error = DeveloperReportErrorState(
        error: result.message,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<DeveloperReportListEntity>) {
      final reportList = result.data.developerReportList.toList();
      emit(DeveloperReportResultState(developerReports: reportList));
    }
  }
}
