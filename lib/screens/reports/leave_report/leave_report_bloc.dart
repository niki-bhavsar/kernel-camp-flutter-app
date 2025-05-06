import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/leave_report_entity.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/screens/reports/leave_report/bloc/leave_report_state.dart';

class LeaveReportBloc extends Cubit<LeaveReportState> {
  final ReportRepository reportRepository;
  final ContactRepository contactRepository;
  int year;
  List<LeaveInfo> reports = [];

  LeaveReportBloc({
    required this.reportRepository,
    required this.contactRepository,
    required this.year,
  }) : super(LeaveReportInitialState());

  fetchReport() async {
    emit(LeaveReportLoadingState());

    final result = await reportRepository.getEmployeeLeaveReport(year);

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
      reports = reportList;
      emit(LeaveReportResultState(reports: reportList));
    }
  }
}
