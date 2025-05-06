import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/reports/download/billable_hours_report_download.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../common/date_range_picker.dart';
import '../common/responsive_data_column.dart';
import 'bloc/developer_report_state.dart';
import 'developer_report_bloc.dart';
import 'widget/developer_report_state_view.dart';
import 'widget/developer_report_table.dart';

class BillableHoursByDeveloperReportScreen extends StatelessWidget {
  final DateRange dateRange;

  const BillableHoursByDeveloperReportScreen({super.key, required this.dateRange});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.reportBillableHours.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => DeveloperReportBloc(
        dateRange: dateRange,
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..fetchReport(),
      child: const ScaffoldBody(
        child: _DeveloperReportScaffold(),
      ),
    );
  }
}

class _DeveloperReportScaffold extends StatelessWidget {
  const _DeveloperReportScaffold();

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DeveloperReportBloc>();
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('Billable Hours Report'.tr()),
        actions: [
          BlocBuilder<DeveloperReportBloc, DeveloperReportState>(
            builder: (context, state) {
              if (context.isSmallScreen() && bloc.reports.isNotEmpty) {
                return AppIconButton(
                  onPressed: () async {
                    BillableHoursReportDownload().download(bloc.reports, bloc.dateRange);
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
            BlocBuilder<DeveloperReportBloc, DeveloperReportState>(
              builder: (context, state) {
                return Row(
                  children: [
                    SizedBox(
                      width: 320,
                      child: DateRangePicker(
                        onDateRangeSelected: (DateRange? value) {
                          if (value != null) {
                            bloc.dateRange = value;
                            bloc.fetchReport();
                          }
                        },
                        selectedDateRange: bloc.dateRange,
                      ),
                    ),
                    SizedBox(width: 16),
                    if (!context.isSmallScreen() && bloc.reports.isNotEmpty)
                      FilledButton(
                        onPressed: () {
                          BillableHoursReportDownload().download(bloc.reports, bloc.dateRange);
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
              child: BlocConsumer<DeveloperReportBloc, DeveloperReportState>(
                listener: (context, state) {
                  if (state is DeveloperReportErrorState && state.error?.isAuthError() == true) {
                    context.navigateAndReplace(AppRoute.login);
                  }
                },
                builder: (context, state) {
                  if (state is DeveloperReportResultState && state.reports.isNotEmpty) {
                    return ResponsiveDataColumn(
                      child: DeveloperReportTableview(state.reports),
                    );
                  } else {
                    return DeveloperReportStateView(state: state);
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
