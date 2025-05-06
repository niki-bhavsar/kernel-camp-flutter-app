import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/screens/reports/client_report/widget/client_report_state_view.dart';
import 'package:kernel_camp/screens/reports/client_report/widget/client_report_table.dart';
import 'package:kernel_camp/screens/reports/common/date_range_picker.dart';
import 'package:kernel_camp/screens/reports/download/client_report_download.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../../../data/repository/report_repository.dart';
import '../../../firebase/analytics.dart';
import '../common/responsive_data_column.dart';
import 'bloc/client_report_state.dart';
import 'client_report_bloc.dart';

class ClientReportScreen extends StatelessWidget {
  final DateRange dateRange;

  const ClientReportScreen({
    super.key,
    required this.dateRange,
  });

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.reportClientHours.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => ClientReportBloc(
        dateRange: dateRange,
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..fetchReport(),
      child: const ScaffoldBody(
        child: _ClientReportScaffold(),
      ),
    );
  }
}

class _ClientReportScaffold extends StatefulWidget {
  const _ClientReportScaffold();

  @override
  State<_ClientReportScaffold> createState() => _ClientReportScaffoldState();
}

class _ClientReportScaffoldState extends State<_ClientReportScaffold> {
  @override
  Widget build(BuildContext context) {
    final bloc = context.read<ClientReportBloc>();
    return ScaffoldBody(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          forceMaterialTransparency: true,
          title: Text('reportJourney_clientReport_title'.tr()),
          actions: [
            BlocBuilder<ClientReportBloc, ClientReportState>(
              builder: (context, state) {
                if (context.isSmallScreen() && bloc.reports.isNotEmpty) {
                  return AppIconButton(
                    onPressed: () async {
                      ClientReportDownload().download(bloc.reports, bloc.dateRange);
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
              BlocBuilder<ClientReportBloc, ClientReportState>(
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
                            ClientReportDownload().download(bloc.reports, bloc.dateRange);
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
                child: BlocConsumer<ClientReportBloc, ClientReportState>(
                  listener: (context, state) {
                    if (state is ClientReportErrorState && state.error?.isAuthError() == true) {
                      context.navigateAndReplace(AppRoute.login);
                    }
                  },
                  builder: (context, state) {
                    if (state is ClientReportResultState && state.reports.isNotEmpty) {
                      return ResponsiveDataColumn(
                        child: ClientReportTableView(state.reports),
                      );
                    } else {
                      return ClientReportStateView(state: state);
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
