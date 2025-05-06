import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/model/active_project_timesheet.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';
import '../../../data/entity/active_project_timesheet_list_entity.dart';
import '../../../data/repository/report_repository.dart';
import 'bloc/deep_dive_report_state.dart';

class DeepDiveReportBloc extends Cubit<DeepDiveReportState> {
  final ReportRepository reportRepository;
  final String? clientId;
  DateRange dateRange;
  List<ActiveProjectTimeSheet> reports = [];

  DeepDiveReportBloc({
    required this.reportRepository,
    required this.dateRange,
    required this.clientId,
  }) : super(DeepDiveReportInitialState());

  fetchReport() async {
    emit(DeepDiveReportLoadingState());

    final startDate = IntlUtil.convertDateToSting(dateRange.start) ?? "";
    final endDate = IntlUtil.convertDateToSting(dateRange.end) ?? "";
    final result = clientId == null
        ? await reportRepository.getTimeSheetByActiveProjects(
            startDate,
            endDate,
          )
        : await reportRepository.getTimeSheetByClientProjectHours(
            startDate,
            endDate,
            clientId ?? "",
          );

    if (result is Failure<ActiveProjectTimesheetListEntity>) {
      final error = DeepDiveReportErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<ActiveProjectTimesheetListEntity>) {
      final reportList = result.data.values.toList();
      reportList.sort((a, b) => b.project.loggedHours.compareTo(a.project.loggedHours));
      reports = reportList;
      emit(DeepDiveReportResultState(reports: reportList));
    }
  }
}
