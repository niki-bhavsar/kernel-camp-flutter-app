import 'package:flutter/material.dart';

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
      DataColumn(label: Text('NonBillable Hours')),
      DataColumn(label: Text('Notes for NonBillable Hours')),
    ];
  }

  List<DataRow> _createRows(List<ActiveProjectReport> projectTimeSheetReport) {
    List<DataRow> rows;

    rows = projectTimeSheetReport
        .map<DataRow>(
          (e) => DataRow(cells: [
            DataCell(Text(e.empName ?? "")),
            DataCell(Center(
                child: Text((double.parse(e.billableHours ?? "0.0") +
                        double.parse(e.nonBillableHours ?? "0.0"))
                    .toString()))),
            DataCell(Center(child: Text(e.billableHours ?? "0"))),
            DataCell(Center(child: Text(e.nonBillableHours ?? "0"))),
            DataCell(Center(child: Text('-'))),
          ]),
        )
        .toList();

    DataRow lastRow = DataRow(
      cells: [
        DataCell(Text("Total")),
        DataCell(Center(child: Text(getTotalHours(projectTimeSheetReport) ?? "0"))),
        DataCell(Center(child: Text(getTotalBillableHours(projectTimeSheetReport) ?? "0"))),
        DataCell(Center(child: Text(getTotalNonBillableHours(projectTimeSheetReport) ?? "0"))),
        DataCell(Center(child: Text('-'))),
      ],
    );
    rows.insert(projectTimeSheetReport.length, lastRow);

    return rows;
  }

  String? getTotalHours(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += double.parse(report.billableHours ?? "0.0") +
          double.parse(report.nonBillableHours ?? "0.0");
    }
    return total.toString();
  }

  String? getTotalBillableHours(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += double.parse(report.billableHours ?? "0.0");
    }
    return total.toString();
  }

  String? getTotalNonBillableHours(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += double.parse(report.nonBillableHours ?? "0.0");
    }
    return total.toString();
  }
}
