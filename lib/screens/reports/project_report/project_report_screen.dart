import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/screens/reports/project_report/widget/project_report_view.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import '../../../data/repository/report_repository.dart';
import '../../../firebase/analytics.dart';
import 'bloc/project_report_event.dart';
import 'bloc/project_report_state.dart';
import 'project_report_bloc.dart';
import 'widget/project_report_state_view.dart';

class ProjectReportScreen extends StatelessWidget {
  const ProjectReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.projectReportScreen.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => ProjectReportBloc(
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..add(ProjectReportFetchEvent(
        startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
        endDate: DateTime.now().subtract(const Duration(days: 1)),
        projectId: "95"
      )),
      child: const ScaffoldBody(
        child: _ProjectReportScaffold(),
      ),
    );
  }
}

class _ProjectReportScaffold extends StatelessWidget {
  const _ProjectReportScaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('reportJourney_projectReport_title'.tr()),
      ),
      body: BlocConsumer<ProjectReportBloc, ProjectReportState>(
        listener: (context, state) {
          if (state is ProjectReportErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is ProjectReportResultState && state.projectTimeSheet.reports.isNotEmpty) {
            return ProjectReportView(state.projectTimeSheet);
          } else {
            return ProjectReportStateView(
                state: state
            );
          }
        },
      ),
    );
  }
}
