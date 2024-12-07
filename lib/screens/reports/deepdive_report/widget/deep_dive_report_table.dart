import 'package:flutter/material.dart';
import '../../../../data/entity/model/active_project_report.dart';
import '../../../../data/entity/model/active_project_timesheet.dart';

class DeepDiveReportTableview extends StatefulWidget {
  final List<ActiveProjectTimeSheet> activeProjectTimeSheet;

  const DeepDiveReportTableview(this.activeProjectTimeSheet, {super.key});

  @override
  State<DeepDiveReportTableview> createState() => _DeepDiveReportTableviewState();
}

class _DeepDiveReportTableviewState extends State<DeepDiveReportTableview> {
  @override
  Widget build(BuildContext context) {
    return DataTable(
      columns: _createHeaders(widget.activeProjectTimeSheet),
      rows: _createRows(widget.activeProjectTimeSheet),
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
      DataColumn(
        label: Text('Project Name'),
      ),
      DataColumn(label: Text('Total Hours')),
      DataColumn(label: Text('Billable Hours')),
      DataColumn(label: Text('Non-Billable Hours')),
      DataColumn(label: Text('')), //Team Hours'
      DataColumn(label: Text('')),
      DataColumn(label: Text('')),
      DataColumn(label: Text('')),
      DataColumn(label: Text('')),
      DataColumn(label: Text('')),
    ];
  }

  List<DataRow> _createRows(List<ActiveProjectTimeSheet> activeProjectTimeSheet) {
    List<DataRow> rowsArray;

    rowsArray = activeProjectTimeSheet
        .map<DataRow>(
          (e) => DataRow(cells: [
            DataCell(Text(e.project?.projectName ?? "")),
            DataCell(Center(child: Text(e.project?.loggedHours ?? ""))),
            DataCell(Center(child: Text(getBillableHours(e.reports) ?? ""))),
            DataCell(Center(child: Text(getNonBillableHours(e.reports) ?? ""))),
            ..._createSubHeader(e.reports),
          ]),
        )
        .toList();

    DataRow firstRow = DataRow(
      cells: [
        DataCell(Text("")),
        DataCell(Text("")),
        DataCell(Text("")),
        DataCell(Text("")),
        ..._createSubHeader([]),
      ],
    );
    rowsArray.insert(0, firstRow);

    DataRow lastRow = DataRow(
      cells: [
        DataCell(Text("Total")),
        DataCell(Center(child: Text(getTotalLoggedHours(activeProjectTimeSheet) ?? ""))),
        DataCell(Center(child: Text(getTotalBillableHours(activeProjectTimeSheet) ?? ""))),
        DataCell(Center(child: Text(getTotalNonBillableHours(activeProjectTimeSheet) ?? ""))),
        DataCell(Center(
            child: Text(getTotalDepartmentBillableHours(activeProjectTimeSheet, "Web Dev") ?? ""))),
        DataCell(Center(
            child: Text(getTotalDepartmentBillableHours(activeProjectTimeSheet, "App") ?? ""))),
        DataCell(Center(
            child: Text(getTotalDepartmentBillableHours(activeProjectTimeSheet, "QA") ?? ""))),
        DataCell(Center(
            child: Text(getTotalDepartmentBillableHours(activeProjectTimeSheet, "Design") ?? ""))),
        DataCell(Center(
            child: Text(getTotalDepartmentBillableHours(activeProjectTimeSheet, "DevOps") ?? ""))),
        DataCell(Center(
            child: Text(getTotalDepartmentBillableHours(activeProjectTimeSheet, "Kernel") ?? ""))),
      ],
    );
    rowsArray.insert(activeProjectTimeSheet.length + 1, lastRow);
    return rowsArray;
  }

  List<DataCell> _createSubHeader(List<ActiveProjectReport> reports) {
    if (reports.isEmpty) {
      return [
        DataCell(Text('Web')),
        DataCell(Text('App')),
        DataCell(Text('QA')),
        DataCell(Text('Design')),
        DataCell(Text('DevOps')),
        DataCell(Text('PM')),
      ];
    } else {
      return [
        DataCell(Text(getDepartmentBillableHours(reports, "Web Dev") ?? "")),
        DataCell(Text(getDepartmentBillableHours(reports, "App") ?? "")),
        DataCell(Text(getDepartmentBillableHours(reports, "QA") ?? "")),
        DataCell(Text(getDepartmentBillableHours(reports, "Design") ?? "")),
        DataCell(Text(getDepartmentBillableHours(reports, "DevOps") ?? "")),
        DataCell(Text(getDepartmentBillableHours(reports, "Kernel") ?? "")),
      ];
    }
  }

  String? getTotalLoggedHours(List<ActiveProjectTimeSheet> activeProjectTimeSheet) {
    double total = 0;
    for (var timesheet in activeProjectTimeSheet) {
      total += double.parse(timesheet.project?.loggedHours ?? "0.0");
    }
    return total.toString();
  }

  String? getTotalBillableHours(List<ActiveProjectTimeSheet> activeProjectTimeSheet) {
    double total = 0;
    for (var timesheet in activeProjectTimeSheet) {
      total += double.parse(getBillableHours(timesheet.reports) ?? "");
    }
    return total.toString();
  }

  String? getTotalNonBillableHours(List<ActiveProjectTimeSheet> activeProjectTimeSheet) {
    double total = 0;
    for (var timesheet in activeProjectTimeSheet) {
      total += double.parse(getNonBillableHours(timesheet.reports) ?? "");
    }
    return total.toString();
  }

  String? getTotalDepartmentBillableHours(
      List<ActiveProjectTimeSheet> activeProjectTimeSheet, String department) {
    double total = 0;
    for (var timesheet in activeProjectTimeSheet) {
      total += double.parse(getDepartmentBillableHours(timesheet.reports, department) ?? "");
    }
    return total.toString();
  }

  String? getBillableHours(List<ActiveProjectReport> reports) {
    double total = 0;
    for (var report in reports) {
      total += double.parse(report.billableHours ?? "0.0");
    }
    return total.toString();
  }

  String? getNonBillableHours(List<ActiveProjectReport> reports) {
    double total = 0;
    for (var report in reports) {
      total += double.parse(report.nonBillableHours ?? "0.0");
    }
    return total.toString();
  }

  String? getDepartmentBillableHours(List<ActiveProjectReport> reports, String department) {
    double total = 0;
    for (var report in reports) {
      if (report.empDepartment == department) {
        total += double.parse(report.billableHours ?? "0.0");
      }
    }
    return total.toString();
  }
}
