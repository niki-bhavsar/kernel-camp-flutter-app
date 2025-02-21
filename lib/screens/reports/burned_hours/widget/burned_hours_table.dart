import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/active_project_timesheet.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';

class BurnedHoursTableview extends StatefulWidget {
  final List<ActiveProjectTimeSheet> reports;
  final bool isInternIncluded;

  const BurnedHoursTableview(this.reports, {super.key, required this.isInternIncluded});

  @override
  State<BurnedHoursTableview> createState() => _BurnedHoursTableviewState();
}

class _BurnedHoursTableviewState extends State<BurnedHoursTableview> {
  @override
  Widget build(BuildContext context) {
    return DataTable(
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

  List<DataColumn> _createHeaders(List<ActiveProjectTimeSheet> reports) {
    final headers = <DataColumn>[];
    headers.add(DataColumn(label: Text('Employee')));
    headers.add(DataColumn(label: Text('Department')));

    final projectNames = reports.map((e) => getProjectName(e.project.projectName)).toSet().toList();
    for (var projectName in projectNames) {
      headers.add(
        DataColumn(
          label: SizedBox(
            width: 64,
            child: Text(
              projectName,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ),
      );
    }

    headers.add(DataColumn(label: Text('Grand Total')));
    return headers;
  }

  List<DataRow> _createRows(List<ActiveProjectTimeSheet> reports) {
    List<DataRow> dataRowList = [];

    var contacts = context.read<ContactRepository>().getCacheVadodaraOfficeContacts().toList();
    contacts.sort((a, b) => a.fullName().compareTo(b.fullName()));

    final projectNames = reports.map((e) => getProjectName(e.project.projectName)).toSet().toList();
    for (var contact in contacts) {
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
      for (var project in projectNames) {
        final totalHours =
            reports.where((e) => getProjectName(e.project.projectName) == project).map((element) {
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
    for (var project in projectNames) {
      final totalHours =
          reports.where((e) => getProjectName(e.project.projectName) == project).map((element) {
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

  String getProjectName(String projectName) {
    if (projectName.toLowerCase().contains("kernel")) {
      projectName = "Internal";
    } else if (projectName.toLowerCase().contains("tempo") ||
        projectName.toLowerCase().contains("pro")) {
      projectName = "Your Tempo";
    }

    final regex = RegExp(r'^[^(]+');
    final match = regex.firstMatch(projectName);
    return match?.group(0)?.trim() ?? "";
  }
}
