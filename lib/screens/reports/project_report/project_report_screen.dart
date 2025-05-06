import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/active_project.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/reports/common/date_range_picker.dart';
import 'package:kernel_camp/screens/reports/common/responsive_data_column.dart';
import 'package:kernel_camp/screens/reports/download/project_report_download.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../../../data/repository/report_repository.dart';
import 'bloc/project_report_state.dart';
import 'project_report_bloc.dart';
import 'widget/project_report_state_view.dart';
import 'widget/project_report_table.dart';

class ProjectReportScreen extends StatelessWidget {
  final ActiveProject project;
  final DateRange dateRange;

  const ProjectReportScreen({
    super.key,
    required this.project,
    required this.dateRange,
  });

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.reportProjectHours.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => ProjectReportBloc(
        projectId: project.projectId,
        dateRange: dateRange,
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..fetchReport(),
      child: ScaffoldBody(
        child: _ProjectReportScaffold(project),
      ),
    );
  }
}

class _ProjectReportScaffold extends StatelessWidget {
  final ActiveProject project;

  const _ProjectReportScaffold(this.project);

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ProjectReportBloc>();
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text(project.projectName),
        actions: [
          BlocBuilder<ProjectReportBloc, ProjectReportState>(
            builder: (context, state) {
              if (context.isSmallScreen() && bloc.reports.isNotEmpty) {
                return AppIconButton(
                  onPressed: () async {
                    ProjectReportDownload().download2(bloc.reports, project, bloc.dateRange);
                  },
                  icon: Icons.print_outlined,
                );
              } else {
                return const SizedBox();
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
            BlocBuilder<ProjectReportBloc, ProjectReportState>(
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
                          ProjectReportDownload().download2(bloc.reports, project, bloc.dateRange);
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
              child: BlocConsumer<ProjectReportBloc, ProjectReportState>(
                listener: (context, state) {
                  if (state is ProjectReportErrorState && state.error?.isAuthError() == true) {
                    context.navigateAndReplace(AppRoute.login);
                  }
                },
                builder: (context, state) {
                  if (state is ProjectReportResultState && state.reports.isNotEmpty) {
                    return ResponsiveDataColumn(
                      child: ProjectReportTableview(state.reports),
                    );
                  } else {
                    return ProjectReportStateView(state: state);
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
