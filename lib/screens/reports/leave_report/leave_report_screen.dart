import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/reports/common/responsive_data_column.dart';
import 'package:kernel_camp/screens/reports/leave_report/leave_report_bloc.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/leave_report_state.dart';
import 'widget/leave_report_state_view.dart';
import 'widget/leave_report_table.dart';

class LeaveReportScreen extends StatelessWidget {
  final DateRange dateRange;

  const LeaveReportScreen({
    super.key,
    required this.dateRange,
  });

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.reportMasterLeave.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => LeaveReportBloc(
        dateRange: dateRange,
        contactRepository: context.read<ContactRepository>(),
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..fetchReport(),
      child: ScaffoldBody(
        child: _LeaveReportScaffold(),
      ),
    );
  }
}

class _LeaveReportScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text("Leave Report"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: BlocConsumer<LeaveReportBloc, LeaveReportState>(
                listener: (context, state) {
                  if (state is LeaveReportErrorState && state.error?.isAuthError() == true) {
                    context.navigateAndReplace(AppRoute.login);
                  }
                },
                builder: (context, state) {
                  if (state is LeaveReportResultState && state.reports.isNotEmpty) {
                    return ResponsiveDataColumn(
                      child: LeaveReportTableview(state.reports),
                    );
                  } else {
                    return LeaveReportStateView(state: state);
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
