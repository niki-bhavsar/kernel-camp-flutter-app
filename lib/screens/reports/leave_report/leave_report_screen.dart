import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/reports/common/responsive_data_column.dart';
import 'package:kernel_camp/screens/reports/download/leave_report_download.dart';
import 'package:kernel_camp/screens/reports/leave_report/leave_report_bloc.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/year_dropdown.dart';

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
        year: dateRange.start.year,
        contactRepository: context.read<ContactRepository>(),
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..fetchReport(),
      child: ScaffoldBody(
        child: _LeaveReportScaffold(),
      ),
    );
  }
}

class _LeaveReportScaffold extends StatefulWidget {
  const _LeaveReportScaffold();

  @override
  State<_LeaveReportScaffold> createState() => _LeaveReportScaffoldState();
}

class _LeaveReportScaffoldState extends State<_LeaveReportScaffold> {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<LeaveReportBloc>();
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text("Leave Report"),
        actions: [
          BlocBuilder<LeaveReportBloc, LeaveReportState>(
            builder: (context, state) {
              if (context.isSmallScreen() && bloc.reports.isNotEmpty) {
                return AppIconButton(
                  onPressed: () async {
                    LeaveReportDownload().download(bloc.reports, bloc.year);
                  },
                  icon: Icons.print_outlined,
                );
              } else {
                return SizedBox();
              }
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<LeaveReportBloc, LeaveReportState>(
              builder: (context, state) {
                return Row(
                  children: [
                    YearDropdown(
                      // Pre-select the current year (or customize)
                      initialYear: context.read<LeaveReportBloc>().year,
                      firstYear: 2024,
                      lastYear: DateTime.now().year,
                      hintText: "Select year",
                      onChanged: (int? year) {
                        // Update your form's state when the year changes
                        setState(() {
                          var bloc = context.read<LeaveReportBloc>();
                          bloc.year = year ?? DateTime.now().year;
                          bloc.fetchReport();
                        });
                      },
                    ),
                    SizedBox(width: 16),
                    if (!context.isSmallScreen() && bloc.reports.isNotEmpty)
                      FilledButton(
                        onPressed: () {
                          LeaveReportDownload().download(bloc.reports, bloc.year);
                        },
                        child: Text(
                          'action_export_excel'.tr().toUpperCase(),
                        ),
                      ),
                  ],
                );
              },
            ),
            SizedBox(height: 16),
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
