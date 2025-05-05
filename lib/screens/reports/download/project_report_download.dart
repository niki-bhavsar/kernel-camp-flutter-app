import 'dart:io';

import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/model/active_project.dart';
import 'package:kernel_camp/data/entity/model/active_project_report.dart';
import 'package:kernel_camp/data/entity/model/active_project_timesheet.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../common/base_report_download.dart';

class ProjectReportDownload extends BaseReportDownload {
  download(List<ActiveProjectTimeSheet> reports, DateRange dateRange) async {
    final excel = Excel.createExcel();
    final title = "Project Report";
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
    setCell(sheetObject, "B1", "To track all billable hours of the kernel projects");

    setCell(sheetObject, "A2", "Duration");
    setCell(sheetObject, "B2", getDuration(dateRange));

    setCell(sheetObject, "A4", "Hours by Projects", style: headerStyle);

    // Add column titles
    const titles = [
      "Project Name",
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
      setCell(sheetObject, "A$index", report.project.projectName);

      setCell(
        sheetObject,
        "B$index",
        report.project.loggedHours != 0 ? report.project.loggedHours.toStringAsFixed(2) : "",
      );

      setCell(
        sheetObject,
        "C$index",
        getBillableHours(report.reports).toStringAsFixed(2),
      );

      var nonBillableHours = getNonBillableHours(report.reports);
      setCell(
        sheetObject,
        "D$index",
        nonBillableHours != 0 ? nonBillableHours.toStringAsFixed(2) : "",
      );

      final webDev = getDepartmentBillableHours(report.reports, "Web Dev");
      setCell(
        sheetObject,
        "E$index",
        webDev != 0 ? webDev.toStringAsFixed(2) : "",
      );

      final app = getDepartmentBillableHours(report.reports, "App");
      setCell(
        sheetObject,
        "F$index",
        app != 0 ? app.toStringAsFixed(2) : "",
      );

      final qa = getDepartmentBillableHours(report.reports, "QA");
      setCell(
        sheetObject,
        "G$index",
        qa != 0 ? qa.toStringAsFixed(2) : "",
      );

      final design = getDepartmentBillableHours(report.reports, "UI/UX");
      setCell(
        sheetObject,
        "H$index",
        design != 0 ? design.toStringAsFixed(2) : "",
      );

      final devops = getDepartmentBillableHours(report.reports, "DevOps");
      setCell(
        sheetObject,
        "I$index",
        devops != 0 ? devops.toStringAsFixed(2) : "",
      );

      final kernel = getDepartmentBillableHours(report.reports, "Kernel");
      setCell(
        sheetObject,
        "J$index",
        kernel != 0 ? kernel.toStringAsFixed(2) : "",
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

    final fileName = '$title.xlsx';
    final fileBytes = excel.save(fileName: fileName);
    // Save the Excel file
    if (!kIsWeb && fileBytes != null) {
      var directory = await getApplicationDocumentsDirectory();

      final path = '$directory/$fileName';
      File(join('$directory/$fileName'))
        ..createSync(recursive: true)
        ..writeAsBytesSync(fileBytes);

      Share.shareXFiles([XFile(path)], text: title);
    }
  }

  download2(List<ActiveProjectReport> reports, ActiveProject project, DateRange dateRange) async {
    final excel = Excel.createExcel();
    final title = "Project Report - ${project.projectName}";
    Sheet sheetObject = excel[title];
    sheetObject.setDefaultColumnWidth(16);
    sheetObject.setColumnWidth(0, 24);
    sheetObject.setColumnWidth(4, 48);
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
    setCell(
        sheetObject, "B1", "To track all billable hours of the '${project.projectName}' project");

    setCell(sheetObject, "A2", "Duration");
    setCell(sheetObject, "B2", getDuration(dateRange));

    setCell(sheetObject, "A4", "Hours by Projects", style: headerStyle);

    // Add column titles
    const titles = [
      "Developer Name",
      "Total Hours",
      "Billable Hours",
      "Non-Billable Hours",
      "Notes for Non-Billable Hours"
    ];
    for (int i = 0; i < titles.length; i++) {
      setCell(sheetObject, "${String.fromCharCode(65 + i)}5", titles[i], style: titleStyle);
    }

    // Add report data
    var index = 6;
    for (var report in reports) {
      setCell(
        sheetObject,
        "A$index",
        report.empName,
      );

      setCell(
        sheetObject,
        "B$index",
        report.totalHours() != 0 ? report.totalHours().toStringAsFixed(2) : "",
      );

      setCell(
        sheetObject,
        "C$index",
        report.billableHours != 0 ? report.billableHours.toStringAsFixed(2) : "",
      );
      setCell(
        sheetObject,
        "D$index",
        report.nonBillableHours != 0 ? report.nonBillableHours.toStringAsFixed(2) : "",
      );

      final nonBillableTasks = reports.expand((e) => e.nonBillableTasks).toSet().toList();
      setCell(
        sheetObject,
        "E$index",
        nonBillableTasks.map((e) => "${e.taskNo}: ${e.taskName}").join("\n"),
      );
      index++;
    }

    // Add totals row
    setCell(
      sheetObject,
      "A$index",
      "Total",
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "B$index",
      getTotalHours2(reports) ?? "",
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "C$index",
      getTotalBillableHours2(reports) ?? "",
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "D$index",
      getTotalNonBillableHours2(reports) ?? "",
      style: boldStyle,
    );

    save(title, excel);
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

  /// ********************* ///

  String? getTotalHours2(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += report.billableHours + report.nonBillableHours;
    }
    return total.toStringAsFixed(2);
  }

  String? getTotalBillableHours2(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += report.billableHours;
    }
    return total.toStringAsFixed(2);
  }

  String? getTotalNonBillableHours2(List<ActiveProjectReport> projectTimeSheetReport) {
    double total = 0;
    for (var report in projectTimeSheetReport) {
      total += report.nonBillableHours;
    }
    return total.toStringAsFixed(2);
  }
}
