import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';

import 'bloc/developer_report_state.dart';

class DeveloperReportBloc extends Cubit<DeveloperReportState> {
  final ReportRepository reportRepository;
  DateRange dateRange;
  List<BillableHoursByDeveloper> reports = [];

  DeveloperReportBloc({
    required this.reportRepository,
    required this.dateRange,
  }) : super(DeveloperReportInitialState());

  fetchReport() async {
    final startDate = IntlUtil.convertDateToSting(dateRange.start) ?? "";
    final endDate = IntlUtil.convertDateToSting(dateRange.end) ?? "";

    emit(DeveloperReportLoadingState());

    final result = await reportRepository.getBillableHoursByDeveloper(startDate, endDate);
    if (result is Failure<BillableHoursByDeveloperEntity>) {
      final error = DeveloperReportErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<BillableHoursByDeveloperEntity>) {
      final reportList = result.data.values.toList();
      final newList = reportList.where((e) {
        return e.empRole != "25";
      }).toList(growable: true);
      newList.sort((a, b) => a.empName.compareTo(b.empName));
      reports = newList;
      emit(DeveloperReportResultState(reports: newList));
    }
  }
}
