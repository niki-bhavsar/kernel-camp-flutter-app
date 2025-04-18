import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/missing_hours_by_developer.dart';

class DeveloperReportTableview extends StatefulWidget {
  final List<MissingHoursByDeveloper> reports;

  const DeveloperReportTableview(this.reports, {super.key});

  @override
  State<DeveloperReportTableview> createState() => _DeveloperReportTableviewState();
}

class _DeveloperReportTableviewState extends State<DeveloperReportTableview> {
  bool _sortAscending = true;
  int _sortColumnIndex = 0;

  _sortColum(int columnIndex, bool ascending) {
    widget.reports.sort((a, b) {
      switch (columnIndex) {
        case 0:
          return ascending ? a.empName.compareTo(b.empName) : b.empName.compareTo(a.empName);
        case 1:
          return ascending
              ? a.submittedHours.compareTo(b.submittedHours)
              : b.submittedHours.compareTo(a.submittedHours);
        case 2:
          return ascending
              ? a.missingHours.compareTo(b.missingHours)
              : b.missingHours.compareTo(a.missingHours);
        case 3:
          return ascending
              ? a.extraHours.compareTo(b.extraHours)
              : b.extraHours.compareTo(a.extraHours);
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
      columns: _createColumns(),
      rows: _createRows(widget.reports),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        borderRadius: BorderRadius.circular(5),
      ),
      clipBehavior: Clip.hardEdge,
      headingRowHeight: 60,
      headingRowColor: WidgetStateProperty.all(Theme.of(context).colorScheme.primaryContainer),
      columnSpacing: 40,
    );
  }

  List<DataColumn> _createColumns() {
    return [
      DataColumn(
        label: Text('Developer Name'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Logged Hours'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Missing Hours'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Extra Hours'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Expected Hours'),
        onSort: _sortColum,
      ),
    ];
  }

  List<DataRow> _createRows(List<MissingHoursByDeveloper> developerReport) {
    List<DataRow> rows = [];

    for (final e in developerReport) {
      final cells = [
        DataCell(Text(e.empName)),
        DataCell(Center(child: Text(e.submittedHours.toStringAsFixed(2)))),
      ];

      final missingHours = e.missingHours.toStringAsFixed(2);
      cells.add(DataCell(Center(child: Text(e.missingHours != 0 ? missingHours : ""))));

      final extraHours = e.extraHours.toStringAsFixed(2);
      cells.add(DataCell(Center(child: Text(e.extraHours != 0 ? extraHours : ""))));

      cells.add(DataCell(Center(child: Text(e.totalHours.toStringAsFixed(2)))));
      rows.add(DataRow(
        cells: cells,
        onSelectChanged: (selected) {
          context.navigateAndPush2(AppRoute.profile, e.empId.toString());
        },
      ));
    }

    DataRow lastRow = DataRow(
      cells: [
        DataCell(Text("Total")),
        DataCell(Center(child: Text(getTotalSubmittedHours(developerReport)))),
        DataCell(Center(child: Text(getTotalMissingHours(developerReport)))),
        DataCell(Center(child: Text(getTotalExtraHours(developerReport)))),
        DataCell(Center(child: Text(getTotalHours(developerReport)))),
      ],
    );
    rows.add(lastRow);
    return rows;
  }

  String getTotalSubmittedHours(List<MissingHoursByDeveloper> developerReport) {
    return developerReport.map((e) => e.submittedHours).reduce((a, b) => a + b).toStringAsFixed(2);
  }

  String getTotalMissingHours(List<MissingHoursByDeveloper> developerReport) {
    return developerReport.map((e) => e.missingHours).reduce((a, b) => a + b).toStringAsFixed(2);
  }

  String getTotalExtraHours(List<MissingHoursByDeveloper> developerReport) {
    return developerReport.map((e) => e.extraHours).reduce((a, b) => a + b).toStringAsFixed(2);
  }

  String getTotalHours(List<MissingHoursByDeveloper> developerReport) {
    return developerReport.map((e) => e.totalHours).reduce((a, b) => a + b).toStringAsFixed(2);
  }
}
