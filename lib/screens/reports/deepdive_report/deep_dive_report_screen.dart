import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/screens/reports/deepdive_report/widget/deep_dive_report_state_view.dart';
import 'package:kernel_camp/screens/reports/deepdive_report/widget/deep_dive_report_view.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import '../../../data/repository/report_repository.dart';
import '../../../firebase/analytics.dart';
import 'bloc/deep_dive_report_event.dart';
import 'bloc/deep_dive_report_state.dart';
import 'deep_dive_report_bloc.dart';

class DeepDiveReportScreen extends StatelessWidget {
  const DeepDiveReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.deepDiveReportScreen.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => DeepDiveReportBloc(
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..add(DeepDiveReportFetchEvent(
        startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
        endDate: DateTime.now().subtract(const Duration(days: 1)),
      )
      ),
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
    return ScaffoldBody(
        child: Scaffold(
          resizeToAvoidBottomInset: true,
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            forceMaterialTransparency: true,
            title: Text('reportJourney_deepDiveReport_title'.tr()),
          ),
          body: BlocConsumer<DeepDiveReportBloc, DeepDiveReportState>(
            listener: (context, state) {
              if (state is DeepDiveReportErrorState && state.isAuthError) {
                context.navigateAndReplace(AppRoute.login);
              }
            },
            builder: (context, state) {
              if (state is DeepDiveReportResultState &&
                  state.activeProjectTimeSheets.isNotEmpty) {
                return DeepDiveReportView(state.activeProjectTimeSheets);
              } else {
                return DeepDiveReportStateView(state: state);
              }
            },
          ),
        )
    );
  }
}











