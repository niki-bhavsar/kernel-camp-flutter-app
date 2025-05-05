import 'package:excel/excel.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/model/active_client_timesheet.dart';
import 'package:kernel_camp/data/entity/model/active_project_report.dart';

import '../common/base_report_download.dart';

class ClientReportDownload extends BaseReportDownload {
  download(List<ActiveClientTimesheet> reports, DateRange dateRange) async {
    final excel = Excel.createExcel();
    final title = "Client Report";
    Sheet sheetObject = excel[title];
    sheetObject.setDefaultColumnWidth(16);
    sheetObject.setColumnWidth(0, 32);
    sheetObject.setColumnWidth(10, 36);
    excel.setDefaultSheet(title);

    // Header styles
    CellStyle headerStyle = CellStyle(bold: true, italic: true);
    CellStyle titleStyle = CellStyle(
      bold: true,
      fontColorHex: ExcelColor.white,
      backgroundColorHex: ExcelColor.green,
      horizontalAlign: HorizontalAlign.Left,
      verticalAlign: VerticalAlign.Center,
    );

    CellStyle boldStyle = CellStyle(
      bold: true,
    );

    // Add headers
    setCell(sheetObject, "A1", "Purpose");
    setCell(sheetObject, "B1", "To track all billable hours of the kernel clients");

    setCell(sheetObject, "A2", "Duration");
    setCell(sheetObject, "B2", getDuration(dateRange));

    setCell(sheetObject, "A4", "Hours by Clients", style: headerStyle);

    // Add column titles
    const titles = [
      "Client Name",
      "Total Hours",
      "Billable Hours",
      "Non-Billable Hours",
      "Web",
      "App",
      "QA",
      "Design",
      "DevOps",
      "PM",
      "Notes for Non-Billable Hours"
    ];
    for (int i = 0; i < titles.length; i++) {
      setCell(sheetObject, "${String.fromCharCode(65 + i)}5", titles[i], style: titleStyle);
    }

    /*sheetObject.merge(
      CellIndex.indexByString('E5'),
      CellIndex.indexByString('J5'),
      customValue: TextCellValue('Team Hours'),
    );

    const subtitles = ["", "", "", "", "Web", "App", "QA", "Design", "DevOps", "PM", ""];
    for (int i = 0; i < titles.length; i++) {
      setCell(sheetObject, "${String.fromCharCode(65 + i)}6", subtitles[i], style: titleStyle);
    }*/

    // Add report data
    var index = 6;
    for (var report in reports) {
      setCell(sheetObject, "A$index", report.client.clientName);

      setCell(
        sheetObject,
        "B$index",
        report.client.loggedHours != 0 ? report.client.loggedHours.toStringAsFixed(2) : "",
      );

      final billableHours = getBillableHours(report.reports);
      setCell(
        sheetObject,
        "C$index",
        billableHours != 0 ? billableHours.toStringAsFixed(2) : "",
      );

      final nonBillableHours = getNonBillableHours(report.reports);
      setCell(
        sheetObject,
        "D$index",
        nonBillableHours != 0 ? nonBillableHours.toStringAsFixed(2) : "",
      );

      final webHours = getDepartmentBillableHours(report.reports, "Web Dev");
      setCell(
        sheetObject,
        "E$index",
        webHours != 0 ? webHours.toStringAsFixed(2) : "",
      );

      final appHours = getDepartmentBillableHours(report.reports, "App");
      setCell(
        sheetObject,
        "F$index",
        appHours != 0 ? appHours.toStringAsFixed(2) : "",
      );

      final qaHours = getDepartmentBillableHours(report.reports, "QA");
      setCell(
        sheetObject,
        "G$index",
        qaHours != 0 ? qaHours.toStringAsFixed(2) : "",
      );

      final designHours = getDepartmentBillableHours(report.reports, "UI/UX");
      setCell(
        sheetObject,
        "H$index",
        designHours != 0 ? designHours.toStringAsFixed(2) : "",
      );

      final devopsHours = getDepartmentBillableHours(report.reports, "DevOps");
      setCell(
        sheetObject,
        "I$index",
        devopsHours != 0 ? devopsHours.toStringAsFixed(2) : "",
      );

      final pmHours = getDepartmentBillableHours(report.reports, "Kernel");
      setCell(
        sheetObject,
        "J$index",
        pmHours != 0 ? pmHours.toStringAsFixed(2) : "",
      );

      final nonBillableTasks = report.reports.expand((e) => e.nonBillableTasks).toSet().toList();
      setCell(
        sheetObject,
        "K$index",
        nonBillableTasks.map((e) => "${e.taskNo}: ${e.taskName}").join("\n"),
      );
      index++;
    }

    // Add totals row
    setCell(sheetObject, "A$index", "Total", style: boldStyle);
    setCell(
      sheetObject,
      "B$index",
      getTotalLoggedHours(reports),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "C$index",
      getTotalBillableHours(reports),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "D$index",
      getTotalNonBillableHours(reports),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "E$index",
      getTotalDepartmentBillableHours(reports, "Web Dev"),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "F$index",
      getTotalDepartmentBillableHours(reports, "App"),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "G$index",
      getTotalDepartmentBillableHours(reports, "QA"),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "H$index",
      getTotalDepartmentBillableHours(reports, "UI/UX"),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "I$index",
      getTotalDepartmentBillableHours(reports, "DevOps"),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "J$index",
      getTotalDepartmentBillableHours(reports, "Kernel"),
      style: boldStyle,
    );

    save(title, excel);
  }

  String getTotalLoggedHours(List<ActiveClientTimesheet> reports) {
    return reports.map((e) => e.client.loggedHours).reduce((a, b) => a + b).toStringAsFixed(2);
  }

  String getTotalBillableHours(List<ActiveClientTimesheet> reports) {
    return reports
        .map((e) => e.reports.map((r) => r.billableHours).reduce((a, b) => a + b))
        .reduce((a, b) => a + b)
        .toStringAsFixed(2);
  }

  String getTotalNonBillableHours(List<ActiveClientTimesheet> reports) {
    return reports
        .map((e) => e.reports.map((r) => r.nonBillableHours).reduce((a, b) => a + b))
        .reduce((a, b) => a + b)
        .toStringAsFixed(2);
  }

  String getTotalDepartmentBillableHours(
    List<ActiveClientTimesheet> activeClientTimeSheet,
    String department,
  ) {
    double total = 0;
    for (var timesheet in activeClientTimeSheet) {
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
