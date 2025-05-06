import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

import '../../../../data/entity/model/active_project_report.dart';

class ProjectReportTableview extends StatefulWidget {
  final List<ActiveProjectReport> projectTimeSheetReport;

  const ProjectReportTableview(this.projectTimeSheetReport, {super.key});

  @override
  State<ProjectReportTableview> createState() => _ProjectReportTableviewState();
}

class _ProjectReportTableviewState extends State<ProjectReportTableview> {
  @override
  Widget build(BuildContext context) {
    return DataTable(
      showCheckboxColumn: false,
      columns: _createColumns(),
      rows: _createRows(widget.projectTimeSheetReport),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        borderRadius: BorderRadius.circular(5),
      ),
      headingRowHeight: 60,
      headingRowColor: WidgetStateProperty.all(Theme.of(context).colorScheme.primaryContainer),
      columnSpacing: 40,
    );
  }

  List<DataColumn> _createColumns() {
    return [
      DataColumn(label: Text('Developer Name')),
      DataColumn(label: Text('Total Hours')),
      DataColumn(label: Text('Billable Hours')),
      DataColumn(label: Text('Non-Billable Hours')),
      DataColumn(label: Text('Notes for Non-Billable Hours')),
    ];
  }

  List<DataRow> _createRows(List<ActiveProjectReport> projectTimeSheetReport) {
    List<DataRow> rowList = [];

    for (var report in projectTimeSheetReport) {
      List<Widget> taskWidgets = [];
      final nonBillableTasks = report.nonBillableTasks.toSet().toList();
      for (var task in nonBillableTasks) {
        taskWidgets.add(
          TextButton(
            child: Text(
              task.taskNo,
              maxLines: 1,
            ),
            onPressed: () {
              UrlLauncherUtil.openUrl(
                  "https://kerneltracker.kernelequity.com/track/${task.taskNo}");
            },
          ),
        );
      }

      double billableHours = report.billableHours;
      double nonBillableHours = report.nonBillableHours;
      final row = DataRow(
        cells: [
          DataCell(Text(report.empName)),
          DataCell(Center(
              child: Text((report.billableHours + report.nonBillableHours).toStringAsFixed(2)))),
          DataCell(Center(child: Text(billableHours != 0 ? billableHours.toStringAsFixed(2) : ""))),
          DataCell(Center(
              child: Text(nonBillableHours != 0 ? nonBillableHours.toStringAsFixed(2) : ""))),
          DataCell(
            Wrap(
              children: taskWidgets,
            ),
          ),
        ],
        onSelectChanged: (selected) {
          context.navigateAndPush2(AppRoute.profile, report.empId.toString());
        },
      );
      rowList.add(row);
    }

    DataRow lastRow = DataRow(
      cells: [
        DataCell(Text("Total")),
        DataCell(Center(child: Text(getTotalHours(projectTimeSheetReport) ?? "0"))),
        DataCell(Center(child: Text(getTotalBillableHours(projectTimeSheetReport) ?? "0"))),
        DataCell(Center(child: Text(getTotalNonBillableHours(projectTimeSheetReport) ?? "0"))),
        DataCell(Text("")),
      ],
    );
    rowList.add(lastRow);

    return rowList;
  }

  String? getTotalHours(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += report.billableHours + report.nonBillableHours;
    }
    return total.toStringAsFixed(2);
  }

  String? getTotalBillableHours(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += report.billableHours;
    }
    return total.toStringAsFixed(2);
  }

  String? getTotalNonBillableHours(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += report.nonBillableHours;
    }
    return total.toStringAsFixed(2);
  }
}
