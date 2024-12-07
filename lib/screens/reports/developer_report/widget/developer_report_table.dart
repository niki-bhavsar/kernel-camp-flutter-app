import 'package:flutter/material.dart';
import '../../../../data/entity/model/developer_report.dart';

class DeveloperReportTableview extends StatefulWidget {
  final List<DeveloperReport> developerReports;

  const DeveloperReportTableview(this.developerReports, {super.key});

  @override
  State<DeveloperReportTableview> createState() => _DeveloperReportTableviewState();
}

class _DeveloperReportTableviewState extends State<DeveloperReportTableview> {
  late bool _sort;
  @override
  void initState() {
    _sort = false;
    super.initState();
  }

  onSortColum(int columnIndex, bool ascending) {
    if (columnIndex == 0) {
      if (ascending) {
        widget.developerReports.sort((a, b) => a.empName!.compareTo(b.empName!));
      } else {
        widget.developerReports.sort((a, b) => b.empName!.compareTo(a.empName!));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return DataTable(
      sortAscending: _sort,
      sortColumnIndex: 0,
      columns: _createColumns(),
      rows: _createRows(widget.developerReports),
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
      DataColumn(
        label: Text('Developer Name'),
        onSort: (columnIndex, ascending) {
          setState(() {
            _sort = !_sort;
          });
          onSortColum(columnIndex, ascending);
        },
      ),
      DataColumn(label: Text('Logged Hours')),
      DataColumn(label: Text('Missing Hours')),
      DataColumn(label: Text('Extra Hours')),
      DataColumn(label: Text('Expected Hours')),
    ];
  }

  List<DataRow> _createRows(List<DeveloperReport> developerReport) {
    List<DataRow> rows;

    rows = developerReport
        .map<DataRow>(
          (e) => DataRow(cells: [
            DataCell(Text(e.empName ?? "")),
            DataCell(Center(child: Text(e.submittedHours ?? "0"))),
            DataCell(Center(child: Text(e.missingHours == "0" ? "" : e.missingHours ?? "0"))),
            DataCell(Center(child: Text(e.extraHours == "0" ? "" : e.extraHours ?? "0"))),
            DataCell(Center(child: Text(e.totalHours.toString()))),
          ]),
        )
        .toList();

    DataRow lastRow = DataRow(
      cells: [
        DataCell(Text("Total")),
        DataCell(Center(child: Text(getTotalSubmittedHours(developerReport) ?? "0"))),
        DataCell(Center(child: Text(getTotalMissingHours(developerReport) ?? "0"))),
        DataCell(Center(child: Text(getTotalExtraHours(developerReport) ?? "0"))),
        DataCell(Center(child: Text(getTotalHours(developerReport) ?? ""))),
      ],
    );
    rows.insert(developerReport.length, lastRow);

    return rows;
  }

  String? getTotalSubmittedHours(List<DeveloperReport> developerReport) {
    double total = 0;
    for (var report in developerReport) {
      total += double.parse(report.submittedHours ?? "0.0");
    }
    return total.toString();
  }

  String? getTotalMissingHours(List<DeveloperReport> developerReport) {
    double total = 0;
    for (var report in developerReport) {
      total += double.parse(report.missingHours ?? "0.0");
    }
    return total.toString();
  }

  String? getTotalExtraHours(List<DeveloperReport> developerReport) {
    double total = 0;
    for (var report in developerReport) {
      total += double.parse(report.extraHours ?? "0.0");
    }
    return total.toString();
  }

  String? getTotalHours(List<DeveloperReport> developerReport) {
    double total = 0;
    for (var report in developerReport) {
      total += double.parse(report.totalHours.toString());
    }
    return total.toString();
  }
}
