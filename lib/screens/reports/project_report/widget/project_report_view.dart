import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/project_timesheet.dart';
import 'package:kernel_camp/screens/reports/project_report/widget/project_report_table.dart';
import 'package:kernel_camp/screens/reports/reports_dates_widget/reports_dates_widget.dart';
import '../bloc/project_report_event.dart';
import '../project_report_bloc.dart';

class ProjectReportView extends StatefulWidget {
  final ProjectTimeSheet projectTimeSheet;

  const ProjectReportView(this.projectTimeSheet, {super.key});

  @override
  State<ProjectReportView> createState() => _DeveloperReportViewState();
}

class _DeveloperReportViewState extends State<ProjectReportView> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<ProjectReportBloc>();
    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(widget.projectTimeSheet.project),
            const SizedBox(height: 16),
            ReportsDatesWidget(
              startDatePickerController: bloc.startDatePickerController,
              endDatePickerController: bloc.endDatePickerController,
              onDateChanged: (startDate, endDate) {
                bloc.add(ProjectReportFetchEvent(
                    startDate: startDate, endDate: endDate, projectId: "95"));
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
                            child: ProjectReportTableview(widget.projectTimeSheet.reports)))))
          ],
        ));
  }
}
