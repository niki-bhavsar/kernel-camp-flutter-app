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
import 'package:kernel_camp/screens/reports/burned_hours/burned_hours_bloc.dart';
import 'package:kernel_camp/screens/reports/burned_hours/widget/burned_hours_table.dart';
import 'package:kernel_camp/screens/reports/common/date_range_picker.dart';
import 'package:kernel_camp/screens/reports/common/responsive_data_column.dart';
import 'package:kernel_camp/screens/reports/download/burned_hours_report_download.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/burned_hours_state.dart';
import 'widget/burned_hours_state_view.dart';

class BurnedHoursScreen extends StatelessWidget {
  final DateRange dateRange;

  const BurnedHoursScreen({
    super.key,
    required this.dateRange,
  });

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.reportBurnedHours.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => BurnedHoursBloc(
        dateRange: dateRange,
        reportRepository: GetIt.instance.get<ReportRepository>(),
      )..fetchReport(),
      child: const ScaffoldBody(
        child: _BurnedHoursScaffold(),
      ),
    );
  }
}

class _BurnedHoursScaffold extends StatefulWidget {
  const _BurnedHoursScaffold();

  @override
  State<_BurnedHoursScaffold> createState() => _BurnedHoursScaffoldState();
}

class _BurnedHoursScaffoldState extends State<_BurnedHoursScaffold> {
  bool isInternIncluded = false;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<BurnedHoursBloc>();
    return ScaffoldBody(
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          forceMaterialTransparency: true,
          title: Text('reportJourney_burnedReport_burned_hours'.tr()),
          actions: [
            BlocBuilder<BurnedHoursBloc, BurnedHoursState>(
              builder: (context, state) {
                if (context.isSmallScreen() && bloc.reports.isNotEmpty) {
                  return AppIconButton(
                    onPressed: () async {
                      _download(context, bloc);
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
              BlocBuilder<BurnedHoursBloc, BurnedHoursState>(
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
                            _download(context, bloc);
                          },
                          child: Text(
                            'action_export_excel'.tr().toUpperCase(),
                          ),
                        ),
                    ],
                  );
                },
              ),
              SizedBox(height: 8),
              Row(
                children: [
                  Checkbox(
                    value: isInternIncluded,
                    onChanged: (bool? value) {
                      setState(() {
                        isInternIncluded = value!;
                      });
                    },
                  ),
                  Text(
                    'reportJourney_burnedReport_include_interns'.tr(),
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.onSurfaceVariant,
                        ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              Expanded(
                child: BlocConsumer<BurnedHoursBloc, BurnedHoursState>(
                  listener: (context, state) {
                    if (state is BurnedHoursErrorState && state.error?.isAuthError() == true) {
                      context.navigateAndReplace(AppRoute.login);
                    }
                  },
                  builder: (context, state) {
                    if (state is BurnedHoursResultState && state.reports.isNotEmpty) {
                      return ResponsiveDataColumn(
                        child: BurnedHoursTableview(
                          state.reports,
                          isInternIncluded: isInternIncluded,
                        ),
                      );
                    } else {
                      return BurnedHoursStateView(state: state);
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

  _download(BuildContext context, BurnedHoursBloc bloc) {
    var contactList = context.read<ContactRepository>().getCacheVadodaraOfficeContacts().toList();

    if (!isInternIncluded) {
      contactList = contactList.where((element) => element.userRole != "Intern").toList();
    }
    BurnedHoursReportDownload().download(
      bloc.reports,
      contactList,
      bloc.dateRange,
      isInternIncluded,
    );
  }
}
