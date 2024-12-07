import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/reports/deepdive_report/widget/deep_dive_report_table.dart';
import '../../../../data/entity/model/active_project_timesheet.dart';
import '../../reports_dates_widget/reports_dates_widget.dart';
import '../bloc/deep_dive_report_event.dart';
import '../deep_dive_report_bloc.dart';

class DeepDiveReportView extends StatefulWidget {
  final List<ActiveProjectTimeSheet> activeProjectTimeSheet;

  const DeepDiveReportView(this.activeProjectTimeSheet, {super.key});

  @override
  State<DeepDiveReportView> createState() => _DeepDiveReportViewState();
}

class _DeepDiveReportViewState extends State<DeepDiveReportView> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<DeepDiveReportBloc>();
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
                bloc.add(DeepDiveReportFetchEvent(startDate: startDate, endDate: endDate));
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
                            child: DeepDiveReportTableview(widget.activeProjectTimeSheet)))))
          ],
        ));
  }
}
