import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/reports/client_report/client_report_screen.dart';
import 'package:kernel_camp/screens/reports/insights/insights_bloc.dart';
import 'package:kernel_camp/screens/reports/insights/state/insights_report.dart';
import 'package:kernel_camp/screens/reports/insights/state/insights_state.dart';
import 'package:kernel_camp/screens/reports/leave_report/leave_report_screen.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../billable_hours_report/developer_report_page.dart';
import '../burned_hours/burned_hours_screen.dart';
import '../deepdive_report/deep_dive_report_screen.dart';
import '../missing_hours_report/developer_report_page.dart';
import 'widget/insight_state_view.dart';

class InsightsPage extends StatelessWidget {
  const InsightsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.insights.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => InsightsBloc(
        contactRepository: context.read<ContactRepository>(),
        reportRepository: context.read<ReportRepository>(),
      )..fetchReports(),
      child: _InsightsScaffold(),
    );
  }
}

class _InsightsScaffold extends StatelessWidget {
  const _InsightsScaffold();

  static const List<MaterialColor> primaries = <MaterialColor>[
    Colors.red,
    Colors.pink,
    Colors.purple,
    Colors.deepPurple,
    Colors.indigo,
    Colors.blue,
    Colors.cyan,
    Colors.teal,
    Colors.green,
    Colors.lightGreen,
    Colors.orange,
    Colors.deepOrange,
    Colors.brown,
  ];

  int getCrossAxisCount(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;
    if (deviceWidth < 600) return 2;
    return (deviceWidth / 280).toInt();
  }

  @override
  Widget build(BuildContext context) {
    var list = primaries.toList(growable: true);
    list.shuffle(Random());
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('Kernel Insights'),
        centerTitle: false,
        forceMaterialTransparency: true,
        automaticallyImplyLeading: false,
      ),
      body: BlocConsumer<InsightsBloc, InsightsState>(
        listener: (context, state) {
          if (state is InsightsErrorState && state.error?.isAuthError() == true) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is InsightsResultState && state.reports.isNotEmpty) {
            return AlignedGridView.count(
              crossAxisCount: getCrossAxisCount(context),
              mainAxisSpacing: 16.0,
              crossAxisSpacing: 16.0,
              itemCount: state.reports.length,
              padding: EdgeInsets.symmetric(horizontal: 16),
              itemBuilder: (context, index) {
                final color = list[index];
                var report = state.reports[index];
                return _ReportCard(
                  report: report,
                  color: color,
                  onTap: () {
                    _onTap(context, report);
                  },
                );
              },
            );
          } else {
            return InsightStateView(state: state);
          }
        },
      ),
    );
  }

  _onTap(BuildContext context, InsightsReport report) {
    switch (report.type) {
      case InsightsReportType.missingHours:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => MissingHoursByDeveloperReportScreen(dateRange: report.dateRange),
          ),
        );
        break;
      case InsightsReportType.billableHours:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BillableHoursByDeveloperReportScreen(
              dateRange: report.dateRange,
            ),
          ),
        );
        break;
      case InsightsReportType.deepDiveHours:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DeepDiveReportScreen(dateRange: report.dateRange),
          ),
        );
        break;
      case InsightsReportType.projectHours:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DeepDiveReportScreen(dateRange: report.dateRange),
          ),
        );
        break;
      case InsightsReportType.burnedHours:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => BurnedHoursScreen(dateRange: report.dateRange),
          ),
        );
        break;
      case InsightsReportType.clientHours:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ClientReportScreen(dateRange: report.dateRange),
          ),
        );
        break;
      case InsightsReportType.leaveReport:
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => LeaveReportScreen(dateRange: report.dateRange),
          ),
        );
        break;
    }
  }
}

class _ReportCard extends StatelessWidget {
  final InsightsReport report;
  final VoidCallback? onTap;
  final Color color;

  const _ReportCard({
    required this.report,
    required this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: EdgeInsets.zero,
        color: color.withValues(alpha: 0.2),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                report.icon,
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const SizedBox(height: 8),
              Text(
                report.value,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
              ),
              Text(
                report.label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 2),
              Text(
                getDateRange(),
                style: Theme.of(context).textTheme.labelMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }

  String getDateRange() {
    final startDate = IntlUtil.format(report.dateRange.start, pattern: "dd MMM") ?? "";
    final endDate = IntlUtil.format(report.dateRange.end, pattern: "dd MMM, yyyy") ?? "";
    final dateRange = "$startDate - $endDate";
    if (report.type == InsightsReportType.deepDiveHours) {
      return "$dateRange (Last week)";
    }
    return dateRange;
  }
}
