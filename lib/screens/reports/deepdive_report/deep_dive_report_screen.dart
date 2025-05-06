import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/screens/reports/common/date_range_picker.dart';
import 'package:kernel_camp/screens/reports/deepdive_report/widget/deep_dive_report_state_view.dart';
import 'package:kernel_camp/screens/reports/download/project_report_download.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../../../data/repository/report_repository.dart';
import '../../../firebase/analytics.dart';
import '../common/responsive_data_column.dart';
import 'bloc/deep_dive_report_state.dart';
import 'deep_dive_report_bloc.dart';
import 'widget/deep_dive_report_table.dart';

class DeepDiveReportScreen extends StatelessWidget {
  final DateRange dateRange;
  final String? clientId;

  const DeepDiveReportScreen({
    super.key,
    required this.dateRange,
    this.clientId,
  });

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.reportDeepDiveHours.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => DeepDiveReportBloc(
        dateRange: dateRange,
        reportRepository: GetIt.instance.get<ReportRepository>(),
        clientId: clientId,
      )..fetchReport(),
      child: const ScaffoldBody(
        child: _DeepDiveReportScaffold(),
      ),
    );
  }
}

class _DeepDiveReportScaffold extends StatefulWidget {
  const _DeepDiveReportScaffold();

  @override
  State<_DeepDiveReportScaffold> createState() => _DeepDiveReportScaffoldState();
}

class _DeepDiveReportScaffoldState extends State<_DeepDiveReportScaffold> {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<DeepDiveReportBloc>();
    return ScaffoldBody(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          forceMaterialTransparency: true,
          title: Text('reportJourney_deepDiveReport_title'.tr()),
          actions: [
            BlocBuilder<DeepDiveReportBloc, DeepDiveReportState>(
              builder: (context, state) {
                if (context.isSmallScreen() && bloc.reports.isNotEmpty) {
                  return AppIconButton(
                    onPressed: () async {
                      ProjectReportDownload().download(bloc.reports, bloc.dateRange);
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
              BlocBuilder<DeepDiveReportBloc, DeepDiveReportState>(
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
                            ProjectReportDownload().download(bloc.reports, bloc.dateRange);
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
                child: BlocConsumer<DeepDiveReportBloc, DeepDiveReportState>(
                  listener: (context, state) {
                    if (state is DeepDiveReportErrorState && state.error?.isAuthError() == true) {
                      context.navigateAndReplace(AppRoute.login);
                    }
                  },
                  builder: (context, state) {
                    if (state is DeepDiveReportResultState && state.reports.isNotEmpty) {
                      return ResponsiveDataColumn(
                        child: DeepDiveReportTableview(state.reports),
                      );
                    } else {
                      return DeepDiveReportStateView(state: state);
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
