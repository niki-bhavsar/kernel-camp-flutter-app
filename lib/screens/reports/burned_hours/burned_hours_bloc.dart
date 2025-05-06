import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/active_client_timesheet_list_entity.dart';
import 'package:kernel_camp/data/entity/model/active_client_timesheet.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';

import 'bloc/burned_hours_state.dart';

class BurnedHoursBloc extends Cubit<BurnedHoursState> {
  final ReportRepository reportRepository;
  DateRange dateRange;
  List<ActiveClientTimesheet> reports = [];

  BurnedHoursBloc({
    required this.reportRepository,
    required this.dateRange,
  }) : super(BurnedHoursInitialState());

  fetchReport() async {
    emit(BurnedHoursLoadingState());

    final startDate = IntlUtil.convertDateToSting(dateRange.start) ?? "";
    final endDate = IntlUtil.convertDateToSting(dateRange.end) ?? "";
    final result = await reportRepository.getTimeSheetByActiveClients(startDate, endDate);
    if (result is Failure<ActiveClientTimesheetListEntity>) {
      final error = BurnedHoursErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<ActiveClientTimesheetListEntity>) {
      final reportList = result.data.values.toList();
      reportList.sort((a, b) => b.client.loggedHours.compareTo(a.client.loggedHours));
      reports = reportList;
      emit(BurnedHoursResultState(reports: reportList));
    }
  }
}
