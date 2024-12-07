import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/reports/developer_report/widget/developer_report_table.dart';
import '../../../../data/entity/model/developer_report.dart';
import '../../reports_dates_widget/reports_dates_widget.dart';
import '../bloc/developer_report_event.dart';
import '../developer_report_bloc.dart';

class DeveloperReportView extends StatefulWidget {
  final List<DeveloperReport> developerReports;

  const DeveloperReportView(this.developerReports, {super.key});

  @override
  State<DeveloperReportView> createState() => _DeveloperReportViewState();
}

class _DeveloperReportViewState extends State<DeveloperReportView> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<DeveloperReportBloc>();
    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ReportsDatesWidget(
              startDatePickerController: bloc.startDatePickerController,
              endDatePickerController: bloc.endDatePickerController,
              onDateChanged: (startDate, endDate) {
                bloc.add(DeveloperReportFetchEvent(startDate: startDate, endDate: endDate));
              },
            ),
            const SizedBox(height: 16),
            Flexible(
                child: SingleChildScrollView(
                    scrollDirection: Axis.vertical,
                    child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: FittedBox(
                            fit: BoxFit.fill,
                            child: DeveloperReportTableview(widget.developerReports)))))
          ],
        ));
  }
}
