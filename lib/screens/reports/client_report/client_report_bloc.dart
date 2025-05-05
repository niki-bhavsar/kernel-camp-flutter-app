import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/model/active_client_timesheet.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/intl_util.dart';
import '../../../data/entity/active_client_timesheet_list_entity.dart';
import '../../../data/repository/report_repository.dart';
import 'bloc/client_report_state.dart';

class ClientReportBloc extends Cubit<ClientReportState> {
  final ReportRepository reportRepository;
  DateRange dateRange;
  List<ActiveClientTimesheet> reports = [];

  ClientReportBloc({
    required this.reportRepository,
    required this.dateRange,
  }) : super(ClientReportInitialState());

  fetchReport() async {
    emit(ClientReportLoadingState());

    final startDate = IntlUtil.convertDateToSting(dateRange.start) ?? "";
    final endDate = IntlUtil.convertDateToSting(dateRange.end) ?? "";
    final result = await reportRepository.getTimeSheetByActiveClients(startDate, endDate);
    if (result is Failure<ActiveClientTimesheetListEntity>) {
      final error = ClientReportErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<ActiveClientTimesheetListEntity>) {
      final reportList = result.data.values.toList();
      reportList.sort((a, b) => b.client.loggedHours.compareTo(a.client.loggedHours));
      reports = reportList;
      emit(ClientReportResultState(reports: reportList));
    }
  }
}
