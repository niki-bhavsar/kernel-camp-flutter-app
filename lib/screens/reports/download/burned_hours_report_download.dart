import 'package:excel/excel.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:kernel_camp/data/entity/model/active_client_timesheet.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';

import '../common/base_report_download.dart';

class BurnedHoursReportDownload extends BaseReportDownload {
  download(
    List<ActiveClientTimesheet> reports,
    List<Contact> contactList,
    DateRange dateRange,
    var isInternIncluded,
  ) async {
    final excel = Excel.createExcel();
    final title = "Burned Report";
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
    setCell(sheetObject, "B1", "To track developer's burned hours");

    setCell(sheetObject, "A2", "Duration");
    setCell(sheetObject, "B2", getDuration(dateRange));

    setCell(sheetObject, "A4", "Hours by Client", style: headerStyle);

    // Add column titles
    final clientNames = reports.map((e) => e.client.clientName).toSet();
    final titles = ["Employee", "Department", ...clientNames, "Grant Total"];
    for (int i = 0; i < titles.length; i++) {
      setCell(sheetObject, "${String.fromCharCode(65 + i)}5", titles[i], style: titleStyle);
    }

    // Add report data
    var index = 6;
    for (int i = 0; i < contactList.length; i++) {
      final contact = contactList[i];
      setCell(sheetObject, "A$index", contact.fullName());
      setCell(sheetObject, "B$index", contact.department ?? "");

      int clientIndex = 0;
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

        setCell(sheetObject, "${String.fromCharCode(65 + 2 + clientIndex)}$index",
            totalHours == 0 ? "" : totalHours.toStringAsFixed(2));
        clientIndex++;
      }

      setCell(
        sheetObject,
        "${String.fromCharCode(65 + 2 + clientIndex)}$index",
        grandTotal == 0 ? "" : grandTotal.toStringAsFixed(2),
        style: boldStyle,
      );

      index++;
    }

    setCell(sheetObject, "B$index", "Grand Total", style: boldStyle);

    double grandTotalClient = 0.0;
    int clientIndex = 0;
    for (var client in clientNames) {
      final totalHours = reports.where((e) => e.client.clientName == client).map((element) {
        if (!isInternIncluded) {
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

      grandTotalClient += totalHours;

      setCell(
        sheetObject,
        "${String.fromCharCode(65 + 2 + clientIndex)}$index",
        totalHours == 0 ? "" : totalHours.toStringAsFixed(2),
        style: boldStyle,
      );
      clientIndex++;
    }

    setCell(
      sheetObject,
      "${String.fromCharCode(65 + 2 + clientIndex)}$index",
      grandTotalClient == 0 ? "" : grandTotalClient.toStringAsFixed(2),
      style: boldStyle,
    );

    save(title, excel);
  }
}
