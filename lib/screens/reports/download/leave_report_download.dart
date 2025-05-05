import 'package:excel/excel.dart';
import 'package:kernel_camp/data/entity/model/leave_info.dart';
import 'package:kernel_camp/util/intl_util.dart';

import '../common/base_report_download.dart';

class LeaveReportDownload extends BaseReportDownload {
  download(List<LeaveInfo> reports, int year) async {
    final excel = Excel.createExcel();
    final title = "Master Leave Report";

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
    setCell(sheetObject, "B1", "To track developer leaves during the current year");

    setCell(sheetObject, "A2", "Duration");
    setCell(sheetObject, "B2", getYearDuration(year));

    setCell(sheetObject, "A4", "Master Leave by Developers", style: headerStyle);

    // Add column titles
    const titles = [
      "Developer Name",
      "Hire Date",
      "Earned Leave",
      "Casual Leave",
      "Sick Leave",
      "Leave without Pay",
      "Total Leave",
    ];

    for (int i = 0; i < titles.length; i++) {
      setCell(sheetObject, "${String.fromCharCode(65 + i)}5", titles[i], style: titleStyle);
    }

    // Add report data
    var index = 6;
    for (var report in reports) {
      setCell(sheetObject, "A$index", report.employeeName ?? "");
      setCell(sheetObject, "B$index", IntlUtil.calendarToSting(report.employeeHireDate) ?? "");

      setCell(
        sheetObject,
        "C$index",
        "${report.availablePaidLeaves?.toStringAsFixed(2) ?? ""}/${report.getTotalPaidLeave().toStringAsFixed(1)}",
      );
      setCell(
        sheetObject,
        "D$index",
        "${report.availableCasualLeave?.toStringAsFixed(2) ?? ""}/${report.getTotalCasualLeave().toStringAsFixed(1)}",
      );
      setCell(
        sheetObject,
        "E$index",
        "${report.availableSickLeaves?.toStringAsFixed(2) ?? ""}/${report.getTotalSickLeave().toStringAsFixed(1)}",
      );

      setCell(
        sheetObject,
        "F$index",
        report.lwp?.toStringAsFixed(1) ?? "",
      );

      setCell(
        sheetObject,
        "G$index",
        "${report.totalAvailable?.toStringAsFixed(2)}/${report.totalLeaves?.toStringAsFixed(1)}",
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

    setCell(
      sheetObject,
      "C$index",
      "$totalAvailablePaidLeaves/$totalPaidLeaves",
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "D$index",
      "$totalAvailableCasualLeaves/$totalCasualLeaves",
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "E$index",
      "$totalAvailableSickLeaves/$totalSickLeaves",
      style: boldStyle,
    );
    setCell(
      sheetObject,
      "F$index",
      totalLwp,
      style: boldStyle,
    );

    setCell(
      sheetObject,
      "G$index",
      "$totalAvailableLeaves/$totalLeaves",
      style: boldStyle,
    );

    save(title, excel);
  }
}
