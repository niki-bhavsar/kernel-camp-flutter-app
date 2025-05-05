import 'package:excel/excel.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/billable_hours_by_developer.dart';

import '../common/base_report_download.dart';

class BillableHoursReportDownload extends BaseReportDownload {
  download(List<BillableHoursByDeveloper> reports, DateRange dateRange) async {
    final excel = Excel.createExcel();
    final title = "Timesheet Report - Billable Hours";
    Sheet sheetObject = excel[title];
    sheetObject.setDefaultColumnWidth(24);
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

    CellStyle boldStyle = CellStyle(bold: true);

    // Add headers
    setCell(sheetObject, "A1", "Purpose");
    setCell(sheetObject, "B1", "To track developer's billable hours during the month");

    setCell(sheetObject, "A2", "Duration");
    setCell(sheetObject, "B2", getDuration(dateRange));

    setCell(sheetObject, "A4", "Hours by Developers", style: headerStyle);

    // Add column titles
    const titles = [
      "Developer Name",
      "Logged Hours",
      "PTO Hours",
      "Billable Hours",
      "Non-Billable Hours",
      "Notes for Non-Billable Hours",
    ];

    for (int i = 0; i < titles.length; i++) {
      setCell(sheetObject, "${String.fromCharCode(65 + i)}5", titles[i], style: titleStyle);
    }

    // Add report data
    var index = 6;
    for (var report in reports) {
      setCell(sheetObject, "A$index", report.empName);

      setCell(
        sheetObject,
        "B$index",
        report.loggedHours != 0 ? report.loggedHours.toStringAsFixed(2) : "",
      );
      setCell(
        sheetObject,
        "C$index",
        report.ptoHours != 0 ? report.ptoHours.toStringAsFixed(2) : "",
      );
      setCell(
        sheetObject,
        "D$index",
        report.billableHours != 0 ? report.billableHours.toStringAsFixed(2) : "",
      );
      setCell(
        sheetObject,
        "E$index",
        report.nonBillableHours != 0 ? report.nonBillableHours.toStringAsFixed(2) : "",
      );

      setCell(
        sheetObject,
        "E$index",
        report.nonBillableTasks.map((e) => "${e.taskNo}: ${e.taskName}").join("\n"),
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
      reports.map((e) => e.loggedHours).reduce((a, b) => a + b).toStringAsFixed(2),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "C$index",
      reports.map((e) => e.ptoHours).reduce((a, b) => a + b).toStringAsFixed(2),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "D$index",
      reports.map((e) => e.billableHours).reduce((a, b) => a + b).toStringAsFixed(2),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "E$index",
      reports.map((e) => e.nonBillableHours).reduce((a, b) => a + b).toStringAsFixed(2),
      style: boldStyle,
    );

    save(title, excel);
  }
}
