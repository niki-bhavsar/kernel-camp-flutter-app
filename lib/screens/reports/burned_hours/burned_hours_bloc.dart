import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/active_project_timesheet_list_entity.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';

import 'bloc/burned_hours_state.dart';

class BurnedHoursBloc extends Cubit<BurnedHoursState> {
  final ReportRepository reportRepository;
  DateRange dateRange;

  BurnedHoursBloc({
    required this.reportRepository,
    required this.dateRange,
  }) : super(BurnedHoursInitialState());

  fetchReport() async {
    emit(BurnedHoursLoadingState());

    final startDate = IntlUtil.convertDateToSting(dateRange.start) ?? "";
    final endDate = IntlUtil.convertDateToSting(dateRange.end) ?? "";
    final result = await reportRepository.getTimeSheetByActiveProjects(startDate, endDate);
    if (result is Failure<ActiveProjectTimesheetListEntity>) {
      final error = BurnedHoursErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<ActiveProjectTimesheetListEntity>) {
      final reportList = result.data.values.toList();
      reportList.sort((a, b) => b.project.loggedHours.compareTo(a.project.loggedHours));
      emit(BurnedHoursResultState(reports: reportList));
    }
  }
}
