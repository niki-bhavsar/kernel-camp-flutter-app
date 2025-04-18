import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/leave_report_entity.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/screens/reports/leave_report/bloc/leave_report_state.dart';

class LeaveReportBloc extends Cubit<LeaveReportState> {
  final ReportRepository reportRepository;
  final ContactRepository contactRepository;
  DateRange dateRange;

  LeaveReportBloc({
    required this.reportRepository,
    required this.contactRepository,
    required this.dateRange,
  }) : super(LeaveReportInitialState());

  fetchReport() async {
    emit(LeaveReportLoadingState());

    final result = await reportRepository.getEmployeeLeaveReport();

    if (result is Failure<LeaveReportEntity>) {
      final error = LeaveReportErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<LeaveReportEntity>) {
      var empIds =
          contactRepository.getCacheVadodaraOfficeContacts().map((e) => e.tskUserId).toList();
      var reportList = result.data.values
          .where((e) => empIds.contains(e.tskUserId) && e.employeeRoleId != "25")
          .toList();
      emit(LeaveReportResultState(reports: reportList));
    }
  }
}
