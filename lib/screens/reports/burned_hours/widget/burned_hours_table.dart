import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/active_client_timesheet.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';

import '../../../../data/entity/model/contact.dart';

class BurnedHoursTableview extends StatefulWidget {
  final List<ActiveClientTimesheet> reports;
  final bool isInternIncluded;

  const BurnedHoursTableview(this.reports, {super.key, required this.isInternIncluded});

  @override
  State<BurnedHoursTableview> createState() => _BurnedHoursTableviewState();
}

class _BurnedHoursTableviewState extends State<BurnedHoursTableview> {
  bool _sortAscending = true;
  int _sortColumnIndex = 0;
  List<Contact> contactList = [];

  @override
  void initState() {
    super.initState();
    contactList = context.read<ContactRepository>().getCacheVadodaraOfficeContacts().toList();
    contactList.sort((a, b) => a.fullName().compareTo(b.fullName()));
  }

  _sortColum(int columnIndex, bool ascending) {
    contactList.sort((a, b) {
      int compareValues(dynamic aValue, dynamic bValue) {
        return ascending ? aValue.compareTo(bValue) : bValue.compareTo(aValue);
      }

      switch (columnIndex) {
        case 0:
          return compareValues(a.fullName(), b.fullName());
        case 1:
          return compareValues(a.department ?? "", b.department ?? "");
        default:
          if (columnIndex == widget.reports.length + 2) {
            double grandTotal1 = 0.0;
            double grandTotal2 = 0.0;
            for (ActiveClientTimesheet report in widget.reports) {
              var filterReports1 = report.reports.where((e) => e.empId == a.id);
              double total1 =
                  filterReports1.map((e) => (e.totalHours())).fold(0.0, (a, b) => a + b);
              grandTotal1 += total1;

              var filterReports2 = report.reports.where((e) => e.empId == b.id);
              double total2 =
                  filterReports2.map((e) => (e.totalHours())).fold(0.0, (a, b) => a + b);
              grandTotal2 += total2;
            }
            return compareValues(grandTotal1, grandTotal2);
          } else {
            var clientData = widget.reports[columnIndex - 2];
            final reportData1 = clientData.reports.firstWhereOrNull((e) => e.empId == a.id);
            final reportData2 = clientData.reports.firstWhereOrNull((e) => e.empId == b.id);
            return compareValues(
              reportData1?.totalHours() ?? 0.0,
              reportData2?.totalHours() ?? 0.0,
            );
          }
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
      sortAscending: _sortAscending,
      sortColumnIndex: _sortColumnIndex,
      columns: _createHeaders(widget.reports),
      rows: _createRows(widget.reports),
      decoration: BoxDecoration(
        border: Border.all(color: Theme.of(context).colorScheme.outline),
        borderRadius: BorderRadius.circular(5),
      ),
      headingRowHeight: 72,
      headingRowColor: WidgetStateProperty.all(Theme.of(context).colorScheme.primaryContainer),
      columnSpacing: 40,
    );
  }

  List<DataColumn> _createHeaders(List<ActiveClientTimesheet> reports) {
    final headers = <DataColumn>[];
    headers.add(DataColumn(
      label: Text('Employee'),
      onSort: _sortColum,
    ));
    headers.add(DataColumn(
      label: Text('Department'),
      onSort: _sortColum,
    ));

    final clientNames = reports.map((e) => e.client.clientName).toSet().toList();
    for (var clientName in clientNames) {
      headers.add(
        DataColumn(
          label: SizedBox(
            width: 64,
            child: Text(
              clientName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          onSort: _sortColum,
        ),
      );
    }

    headers.add(DataColumn(
      label: Text('Grand Total'),
      onSort: _sortColum,
    ));
    return headers;
  }

  List<DataRow> _createRows(List<ActiveClientTimesheet> reports) {
    List<DataRow> dataRowList = [];

    final clientNames = reports.map((e) => e.client.clientName).toSet().toList();
    for (var contact in contactList) {
      if (contact.userRole == "Intern" && !widget.isInternIncluded) continue;
      List<DataCell> cells = [];
      cells.add(DataCell(
        Text(
          contact.fullName(),
        ),
      ));

      cells.add(DataCell(
        Center(
          child: Text(
            contact.department ?? "",
          ),
        ),
      ));

      double grandTotal = 0.0;
      for (var client in clientNames) {
        final totalHours = reports.where((e) => e.client.clientName == client).map((element) {
          var filterReports = element.reports.where((e) => e.empId == contact.id);
          var totalHours = filterReports
              .map((e) => (e.billableHours + e.nonBillableHours))
              .fold(0.0, (a, b) => a + b);
          return totalHours;
        }).fold(0.0, (a, b) => a + b);

        grandTotal += totalHours;
        cells.add(DataCell(
          Center(
            child: Text(
              totalHours == 0 ? "" : totalHours.toStringAsFixed(2),
            ),
          ),
        ));
      }

      cells.add(DataCell(
        Center(
          child: Text(
            grandTotal == 0 ? "" : grandTotal.toStringAsFixed(2),
          ),
        ),
      ));

      dataRowList.add(
        DataRow(
          cells: cells,
        ),
      );
    }

    List<DataCell> cells = [];
    cells.add(DataCell(
      Text(
        "",
      ),
    ));

    cells.add(DataCell(
      Center(
        child: Text(
          "Grant Total",
        ),
      ),
    ));

    double grandTotal = 0.0;
    for (var client in clientNames) {
      final totalHours = reports.where((e) => e.client.clientName == client).map((element) {
        if (!widget.isInternIncluded) {
          var totalHours = element.reports
              .where((repo) => repo.empRole != "25")
              .map((e) => (e.billableHours + e.nonBillableHours))
              .fold(0.0, (a, b) => a + b);
          return totalHours;
        } else {
          var totalHours = element.reports
              .map((e) => (e.billableHours + e.nonBillableHours))
              .fold(0.0, (a, b) => a + b);
          return totalHours;
        }
      }).fold(0.0, (a, b) => a + b);

      grandTotal += totalHours;
      cells.add(DataCell(
        Center(
          child: Text(
            totalHours == 0 ? "" : totalHours.toStringAsFixed(2),
          ),
        ),
      ));
    }

    cells.add(DataCell(
      Center(
        child: Text(
          grandTotal == 0 ? "" : grandTotal.toStringAsFixed(2),
        ),
      ),
    ));

    dataRowList.add(
      DataRow(
        cells: cells,
      ),
    );

    return dataRowList;
  }
}
