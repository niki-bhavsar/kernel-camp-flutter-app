import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

class DeveloperReportTableview extends StatefulWidget {
  final List<BillableHoursByDeveloper> reports;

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
              ? (a.ptoHours + a.billableHours + a.nonBillableHours)
                  .compareTo(b.ptoHours + b.billableHours + b.nonBillableHours)
              : (b.ptoHours + b.billableHours + b.nonBillableHours)
                  .compareTo(a.ptoHours + a.billableHours + a.nonBillableHours);
        case 2:
          return ascending ? a.ptoHours.compareTo(b.ptoHours) : b.ptoHours.compareTo(a.ptoHours);
        case 3:
          return ascending
              ? a.billableHours.compareTo(b.billableHours)
              : b.billableHours.compareTo(a.billableHours);
        case 4:
          return ascending
              ? a.nonBillableHours.compareTo(b.nonBillableHours)
              : b.nonBillableHours.compareTo(a.nonBillableHours);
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
        label: Text('PTO Hours'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Billable Hours'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Non-Billable Hours'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Notes for Non-Billable Hours'),
      ),
    ];
  }

  List<DataRow> _createRows(List<BillableHoursByDeveloper> developerReport) {
    List<DataRow> rows = [];

    for (final e in developerReport) {
      final cells = [
        DataCell(Text(e.empName)),
        DataCell(Center(
            child: Text((e.billableHours + e.nonBillableHours + e.ptoHours).toStringAsFixed(2)))),
      ];

      final missingHours = e.ptoHours.toStringAsFixed(2);
      cells.add(DataCell(Center(child: Text(e.ptoHours != 0 ? missingHours : ""))));

      final extraHours = e.billableHours.toStringAsFixed(2);
      cells.add(DataCell(Center(child: Text(e.billableHours != 0 ? extraHours : ""))));

      cells.add(DataCell(Center(child: Text(e.nonBillableHours.toStringAsFixed(2)))));

      List<Widget> taskWidgets = [];
      for (var task in e.nonBillableTasks) {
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

      cells.add(DataCell(Wrap(
        children: taskWidgets,
      )));

      rows.add(
        DataRow(
          cells: cells,
          onSelectChanged: (selected) {
            context.navigateAndPush2(AppRoute.profile, e.empId.toString());
          },
        ),
      );
    }

    DataRow lastRow = DataRow(
      cells: [
        DataCell(Text("Total")),
        DataCell(Center(child: Text(getTotalSubmittedHours(developerReport)))),
        DataCell(Center(child: Text(getTotalMissingHours(developerReport)))),
        DataCell(Center(child: Text(getTotalExtraHours(developerReport)))),
        DataCell(Center(child: Text(getTotalHours(developerReport)))),
        DataCell(Center(child: Text(""))),
      ],
    );
    rows.add(lastRow);
    return rows;
  }

  String getTotalSubmittedHours(List<BillableHoursByDeveloper> developerReport) {
    return developerReport
        .map((e) => (e.billableHours + e.nonBillableHours + e.ptoHours))
        .reduce((a, b) => a + b)
        .toStringAsFixed(2);
  }

  String getTotalMissingHours(List<BillableHoursByDeveloper> developerReport) {
    return developerReport.map((e) => e.ptoHours).reduce((a, b) => a + b).toStringAsFixed(2);
  }

  String getTotalExtraHours(List<BillableHoursByDeveloper> developerReport) {
    return developerReport.map((e) => e.billableHours).reduce((a, b) => a + b).toStringAsFixed(2);
  }

  String getTotalHours(List<BillableHoursByDeveloper> developerReport) {
    return developerReport
        .map((e) => e.nonBillableHours)
        .reduce((a, b) => a + b)
        .toStringAsFixed(2);
  }
}
