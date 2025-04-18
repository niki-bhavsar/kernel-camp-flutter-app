import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';

import '../../../../util/intl_util.dart';

class LeaveReportTableview extends StatefulWidget {
  final List<LeaveInfo> leaveInfo;

  const LeaveReportTableview(this.leaveInfo, {super.key});

  @override
  State<LeaveReportTableview> createState() => _LeaveReportTableviewState();
}

class _LeaveReportTableviewState extends State<LeaveReportTableview> {
  bool _sortAscending = true;
  int _sortColumnIndex = 0;
  List<LeaveInfo> leaveInfoList = [];

  @override
  void initState() {
    super.initState();
    leaveInfoList = widget.leaveInfo;
    leaveInfoList.sort((a, b) => a.employeeName?.compareTo(b.employeeName ?? "") ?? 0);
  }

  _sortColum(int columnIndex, bool ascending) {
    leaveInfoList.sort((a, b) {
      int compareValues(dynamic aValue, dynamic bValue) {
        return ascending ? aValue.compareTo(bValue) : bValue.compareTo(aValue);
      }

      switch (columnIndex) {
        case 0:
          return compareValues(a.employeeName, b.employeeName);
        case 1:
          return compareValues(a.employeeHireDate, b.employeeHireDate);
        case 2:
          return compareValues(a.availablePaidLeaves, b.availablePaidLeaves);
        case 3:
          return compareValues(a.availableCasualLeave, b.availableCasualLeave);
        case 4:
          return compareValues(a.availableSickLeaves, b.availableSickLeaves);
        case 5:
          return compareValues(a.lwp, b.lwp);
        default:
          return compareValues(a.totalAvailable, b.totalAvailable);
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
      rows: _createRows(leaveInfoList),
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
        label: Text('Name'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Hire Date '),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Earned Leave'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Casual Leave'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Sick Leave'),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Leave without Pay '),
        onSort: _sortColum,
      ),
      DataColumn(
        label: Text('Total Leave'),
        onSort: _sortColum,
      ),
    ];
  }

  List<DataRow> _createRows(List<LeaveInfo> reports) {
    final rows = reports.map((report) {
      final availablePaidLeaves = report.availablePaidLeaves?.toStringAsFixed(1) ?? "0";
      final totalPaidLeaves = report.getTotalPaidLeave().toStringAsFixed(1);

      final availableCasualLeaves = report.availableCasualLeave?.toStringAsFixed(1) ?? "0";
      final totalCasualLeaves = report.getTotalCasualLeave().toStringAsFixed(1);

      final availableSickLeaves = report.availableSickLeaves?.toStringAsFixed(1) ?? "0";
      final totalSickLeaves = report.getTotalSickLeave().toStringAsFixed(1);

      final totalAvailable = report.totalAvailable?.toStringAsFixed(1);
      final totalLeaves = report.totalLeaves?.toStringAsFixed(1);

      return DataRow(
        cells: [
          DataCell(Text(report.employeeName ?? "")),
          DataCell(Text(IntlUtil.calendarToSting(report.employeeHireDate) ?? "")),
          DataCell(Text("$availablePaidLeaves/$totalPaidLeaves")),
          DataCell(Text("$availableCasualLeaves/$totalCasualLeaves")),
          DataCell(Text("$availableSickLeaves/$totalSickLeaves")),
          DataCell(Text(report.lwp?.toStringAsFixed(1) ?? "")),
          DataCell(Text("$totalAvailable/$totalLeaves")),
        ],
        onSelectChanged: (selected) {
          context.navigateAndPush2(AppRoute.profile, report.tskUserId.toString());
        },
      );
    }).toList(growable: true);

    final totalAvailablePaidLeaves =
        reports.fold(0.0, (sum, e) => sum + (e.availablePaidLeaves ?? 0)).toStringAsFixed(1);
    final totalPaidLeaves =
        reports.fold(0.0, (sum, e) => sum + e.getTotalPaidLeave()).toStringAsFixed(1);

    final totalAvailableCasualLeaves =
        reports.fold(0.0, (sum, e) => sum + (e.availableCasualLeave ?? 0)).toStringAsFixed(1);
    final totalCasualLeaves =
        reports.fold(0.0, (sum, e) => sum + e.getTotalCasualLeave()).toStringAsFixed(1);

    final totalAvailableSickLeaves =
        reports.fold(0.0, (sum, e) => sum + (e.availableSickLeaves ?? 0)).toStringAsFixed(1);
    final totalSickLeaves =
        reports.fold(0.0, (sum, e) => sum + e.getTotalSickLeave()).toStringAsFixed(1);

    final totalLwp = reports.fold(0.0, (sum, e) => sum + (e.lwp ?? 0)).toStringAsFixed(1);

    final totalAvailableLeaves =
        reports.fold(0.0, (sum, e) => sum + (e.totalAvailable ?? 0)).toStringAsFixed(1);
    final totalLeaves =
        reports.fold(0.0, (sum, e) => sum + (e.totalLeaves ?? 0)).toStringAsFixed(1);

    rows.add(DataRow(cells: [
      DataCell(Text("Total")),
      DataCell(Text("")),
      DataCell(Text("$totalAvailablePaidLeaves/$totalPaidLeaves")),
      DataCell(Text("$totalAvailableCasualLeaves/$totalCasualLeaves")),
      DataCell(Text("$totalAvailableSickLeaves/$totalSickLeaves")),
      DataCell(Text(totalLwp)),
      DataCell(Text("$totalAvailableLeaves/$totalLeaves")),
    ]));

    return rows;
  }
}
