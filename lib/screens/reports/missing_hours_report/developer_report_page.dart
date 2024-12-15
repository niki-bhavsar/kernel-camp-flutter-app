import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../common/date_range_picker.dart';
import 'bloc/developer_report_state.dart';
import 'developer_report_bloc.dart';
import 'widget/developer_report_state_view.dart';
import 'widget/developer_report_table.dart';

class MissingHoursByDeveloperReportScreen extends StatelessWidget {
  final DateRange dateRange;

  const MissingHoursByDeveloperReportScreen({super.key, required this.dateRange});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.reportMissingHours.logScreenView();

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
        title: Text('reportJourney_developerReport_title'.tr()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BlocBuilder<DeveloperReportBloc, DeveloperReportState>(
              builder: (context, state) {
                return SizedBox(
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
                    return Flexible(
                      child: SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: DeveloperReportTableview(state.reports),
                        ),
                      ),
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
