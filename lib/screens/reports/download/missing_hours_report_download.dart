import 'package:excel/excel.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/missing_hours_by_developer.dart';

import '../common/base_report_download.dart';

class MissingHoursReportDownload extends BaseReportDownload {
  download(List<MissingHoursByDeveloper> reports, DateRange dateRange) async {
    final excel = Excel.createExcel();

    final title = "Timesheet Report - Missing Hours";
    excel.rename(excel.getDefaultSheet() ?? "", title);
    //  excel.setDefaultSheet(title);

    Sheet sheetObject = excel[title];
    sheetObject.setDefaultColumnWidth(24);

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
    setCell(sheetObject, "B1", "To track developer's missing hours during the month");

    setCell(sheetObject, "A2", "Duration");
    setCell(sheetObject, "B2", getDuration(dateRange));

    setCell(sheetObject, "A4", "Hours by Developers", style: headerStyle);

    // Add column titles
    const titles = [
      "Developer Name",
      "Logged Hours",
      "Missing Hours",
      "Extra Hours",
      "Expected Hours"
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
        report.submittedHours != 0 ? report.submittedHours.toStringAsFixed(2) : "",
      );
      setCell(
        sheetObject,
        "C$index",
        report.missingHours != 0 ? report.missingHours.toStringAsFixed(2) : "",
      );
      setCell(
        sheetObject,
        "D$index",
        report.extraHours != 0 ? report.extraHours.toStringAsFixed(2) : "",
      );
      setCell(
        sheetObject,
        "E$index",
        report.totalHours != 0 ? report.totalHours.toStringAsFixed(2) : "",
      );
      index++;
    }

    // Add totals row
    setCell(sheetObject, "A$index", "Total", style: boldStyle);
    setCell(
      sheetObject,
      "B$index",
      reports.map((e) => e.submittedHours).reduce((a, b) => a + b).toStringAsFixed(2),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "C$index",
      reports.map((e) => e.missingHours).reduce((a, b) => a + b).toStringAsFixed(2),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "D$index",
      reports.map((e) => e.extraHours).reduce((a, b) => a + b).toStringAsFixed(2),
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "E$index",
      reports.map((e) => e.totalHours).reduce((a, b) => a + b).toStringAsFixed(2),
      style: boldStyle,
    );

    save(title, excel);
  }
}
