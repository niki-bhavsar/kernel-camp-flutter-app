import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/screens/reports/developer_report/widget/developer_report_view.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import '../../../data/repository/report_repository.dart';
import '../../../firebase/analytics.dart';
import 'bloc/developer_report_event.dart';
import 'bloc/developer_report_state.dart';
import 'developer_report_bloc.dart';
import 'widget/developer_report_state_view.dart';

class DeveloperReportPage extends StatelessWidget {
  const DeveloperReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.developerTrackerReports.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => DeveloperReportBloc(
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..add(DeveloperReportFetchEvent(
        startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
        endDate: DateTime.now().subtract(const Duration(days: 1)),
      )),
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
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('reportJourney_developerReport_title'.tr()),
      ),
      body: BlocConsumer<DeveloperReportBloc, DeveloperReportState>(
        listener: (context, state) {
          if (state is DeveloperReportErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is DeveloperReportResultState && state.developerReports.isNotEmpty) {
            return DeveloperReportView(state.developerReports);
          } else {
            return DeveloperReportStateView(
                state: state
            );
          }
        },
      ),
    );
  }
}
