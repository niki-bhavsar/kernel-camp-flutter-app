import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/reports/project_report/project_report_screen.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

import '../../../../data/entity/model/active_project_report.dart';
import '../../../../data/entity/model/active_project_timesheet.dart';
import '../deep_dive_report_bloc.dart';

class DeepDiveReportTableview extends StatefulWidget {
  final List<ActiveProjectTimeSheet> reports;

  const DeepDiveReportTableview(this.reports, {super.key});

  @override
  State<DeepDiveReportTableview> createState() => _DeepDiveReportTableviewState();
}

class _DeepDiveReportTableviewState extends State<DeepDiveReportTableview> {
  bool _sortAscending = true;
  int _sortColumnIndex = 1;

  _sortColum(int columnIndex, bool ascending) {
    widget.reports.sort((a, b) {
      switch (columnIndex) {
        case 0:
          var aName = a.project.projectName;
          var bName = b.project.projectName;
          return ascending ? aName.compareTo(bName) : bName.compareTo(aName);
        case 1:
          var aHours = a.project.loggedHours;
          var bHours = b.project.loggedHours;
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        case 2:
          var aHours = getBillableHours(a.reports);
          var bHours = getBillableHours(b.reports);
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        case 3:
          var aHours = getNonBillableHours(a.reports);
          var bHours = getNonBillableHours(b.reports);
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        case 4:
          var aHours = getDepartmentBillableHours(a.reports, "Web Dev");
          var bHours = getDepartmentBillableHours(b.reports, "Web Dev");
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        case 5:
          var aHours = getDepartmentBillableHours(a.reports, "App");
          var bHours = getDepartmentBillableHours(b.reports, "App");
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        case 6:
          var aHours = getDepartmentBillableHours(a.reports, "QA");
          var bHours = getDepartmentBillableHours(b.reports, "QA");
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        case 7:
          var aHours = getDepartmentBillableHours(a.reports, "UI/UX");
          var bHours = getDepartmentBillableHours(b.reports, "UI/UX");
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        case 8:
          var aHours = getDepartmentBillableHours(a.reports, "DevOps");
          var bHours = getDepartmentBillableHours(b.reports, "DevOps");
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        case 9:
          var aHours = getDepartmentBillableHours(a.reports, "Kernel");
          var bHours = getDepartmentBillableHours(b.reports, "Kernel");
          return ascending ? aHours.compareTo(bHours) : bHours.compareTo(aHours);
        default:
          return 0;
      }
    });

    setState(() {
      _sortAscending = ascending;
      _sortColumnIndex = columnIndex;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DataTable(
      showCheckboxColumn: false,
      sortAscending: _sortAscending,
      sortColumnIndex: _sortColumnIndex,
      columns: _createHeaders(widget.reports),
      rows: _createRows(widget.reports),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        borderRadius: BorderRadius.circular(5),
      ),
      headingRowHeight: 60,
      headingRowColor: WidgetStateProperty.all(Theme.of(context).colorScheme.primaryContainer),
      columnSpacing: 40,
    );
  }

  List<DataColumn> _createHeaders(List<ActiveProjectTimeSheet> activeProjectTimeSheet) {
    return [
      DataColumn(label: Text('Project Name'), onSort: _sortColum),
      DataColumn(label: Text('Total Hours'), onSort: _sortColum),
      DataColumn(label: Text('Billable Hours'), onSort: _sortColum),
      DataColumn(label: Text('Non-Billable Hours'), onSort: _sortColum),
      DataColumn(label: Center(child: Text('Web')), onSort: _sortColum),
      DataColumn(
          label: Align(alignment: Alignment.centerRight, child: Text('App')), onSort: _sortColum),
      DataColumn(label: Text('QA'), onSort: _sortColum),
      DataColumn(label: Text('Design'), onSort: _sortColum),
      DataColumn(label: Text('DevOps'), onSort: _sortColum),
      DataColumn(label: Text('PM'), onSort: _sortColum),
      DataColumn(
        label: Text('Notes for Non-Billable Hours'),
      ),
    ];
  }

  List<DataRow> _createRows(List<ActiveProjectTimeSheet> reports) {
    List<DataRow> dataRowList = [];

    for (var report in reports) {
      double billableHours = getBillableHours(report.reports);
      double nonBillableHours = getNonBillableHours(report.reports);
      double webHours = getDepartmentBillableHours(report.reports, "Web Dev");
      double appHours = getDepartmentBillableHours(report.reports, "App");
      double qaHours = getDepartmentBillableHours(report.reports, "QA");
      double designHours = getDepartmentBillableHours(report.reports, "UI/UX");
      double devOpsHours = getDepartmentBillableHours(report.reports, "DevOps");
      double kernelHours = getDepartmentBillableHours(report.reports, "Kernel");

      List<Widget> taskWidgets = [];
      final nonBillableTasks = report.reports.expand((e) => e.nonBillableTasks).toSet().toList();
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

      final row = DataRow(
        cells: [
          DataCell(TextButton(
            child: Text(report.project.projectName),
            onPressed: () {
              _onRowCLick(report);
            },
          )),
          DataCell(
            Center(
              child: Text(
                report.project.loggedHours.toStringAsFixed(2),
              ),
            ),
          ),
          DataCell(
            Center(
              child: Text(billableHours != 0 ? billableHours.toStringAsFixed(2) : ""),
            ),
          ),
          DataCell(
            Center(
              child: Text(nonBillableHours != 0 ? nonBillableHours.toStringAsFixed(2) : ""),
            ),
          ),
          DataCell(
            Align(
              alignment: Alignment.centerRight,
              child: Text(webHours != 0 ? webHours.toStringAsFixed(2) : ""),
            ),
          ),
          DataCell(
            Align(
              alignment: Alignment.centerRight,
              child: Text(appHours != 0 ? appHours.toStringAsFixed(2) : ""),
            ),
          ),
          DataCell(
            Align(
              alignment: Alignment.centerRight,
              child: Text(qaHours != 0 ? qaHours.toStringAsFixed(2) : ""),
            ),
          ),
          DataCell(
            Align(
              alignment: Alignment.centerRight,
              child: Text(designHours != 0 ? designHours.toStringAsFixed(2) : ""),
            ),
          ),
          DataCell(
            Align(
              alignment: Alignment.centerRight,
              child: Text(devOpsHours != 0 ? devOpsHours.toStringAsFixed(2) : ""),
            ),
          ),
          DataCell(
            Align(
              alignment: Alignment.centerRight,
              child: Text(kernelHours != 0 ? kernelHours.toStringAsFixed(2) : ""),
            ),
          ),
          DataCell(
            Wrap(
              children: taskWidgets,
            ),
          ),
        ],
        onSelectChanged: (selected) {
          _onRowCLick(report);
        },
      );
      dataRowList.add(row);
    }

    DataRow lastRow = DataRow(
      cells: [
        DataCell(Text("Total")),
        DataCell(Center(child: Text(getTotalLoggedHours(reports)))),
        DataCell(Center(child: Text(getTotalBillableHours(reports)))),
        DataCell(Center(child: Text(getTotalNonBillableHours(reports)))),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              getTotalDepartmentBillableHours(reports, "Web Dev"),
            ),
          ),
        ),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              getTotalDepartmentBillableHours(reports, "App"),
            ),
          ),
        ),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              getTotalDepartmentBillableHours(reports, "QA"),
            ),
          ),
        ),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              getTotalDepartmentBillableHours(reports, "UI/UX"),
            ),
          ),
        ),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              getTotalDepartmentBillableHours(reports, "DevOps"),
            ),
          ),
        ),
        DataCell(
          Align(
            alignment: Alignment.centerRight,
            child: Text(
              getTotalDepartmentBillableHours(reports, "Kernel"),
            ),
          ),
        ),
        DataCell(Center(child: Text(""))),
      ],
    );
    dataRowList.add(lastRow);

    return dataRowList;
  }

  void _onRowCLick(ActiveProjectTimeSheet report) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProjectReportScreen(
          project: report.project,
          dateRange: this.context.read<DeepDiveReportBloc>().dateRange,
        ),
      ),
    );
  }

  String getTotalLoggedHours(List<ActiveProjectTimeSheet> reports) {
    return reports.map((e) => e.project.loggedHours).reduce((a, b) => a + b).toStringAsFixed(2);
  }

  String getTotalBillableHours(List<ActiveProjectTimeSheet> reports) {
    return reports
        .map((e) => e.reports.map((r) => r.billableHours).reduce((a, b) => a + b))
        .reduce((a, b) => a + b)
        .toStringAsFixed(2);
  }

  String getTotalNonBillableHours(List<ActiveProjectTimeSheet> reports) {
    return reports
        .map((e) => e.reports.map((r) => r.nonBillableHours).reduce((a, b) => a + b))
        .reduce((a, b) => a + b)
        .toStringAsFixed(2);
  }

  String getTotalDepartmentBillableHours(
    List<ActiveProjectTimeSheet> activeProjectTimeSheet,
    String department,
  ) {
    double total = 0;
    for (var timesheet in activeProjectTimeSheet) {
      total += getDepartmentBillableHours(timesheet.reports, department);
    }
    return total.toStringAsFixed(2);
  }

  double getBillableHours(List<ActiveProjectReport> reports) {
    return reports.map((e) => e.billableHours).reduce((a, b) => a + b);
  }

  double getNonBillableHours(List<ActiveProjectReport> reports) {
    return reports.map((e) => e.nonBillableHours).reduce((a, b) => a + b);
  }

  double getDepartmentBillableHours(List<ActiveProjectReport> reports, String department) {
    double total = 0;
    for (var report in reports) {
      if (report.empDepartment == department) {
        total += (report.billableHours + report.nonBillableHours);
      }
    }
    return total;
  }
}
