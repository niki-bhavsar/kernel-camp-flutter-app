import 'dart:io';

import 'package:excel/excel.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';
import 'package:intl/intl.dart';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class BaseReportDownload {
  String getDuration(DateRange dateRange) {
    final dtf1 = DateFormat('MMM dd', 'en_US');
    final dtf2 = DateFormat('MMM dd, yyyy', 'en_US');
    return '${dtf1.format(dateRange.start)} - ${dtf2.format(dateRange.end)}';
  }

  String getYearDuration(int year) {
    final dtf1 = DateFormat('MMM dd', 'en_US');
    final dtf2 = DateFormat('MMM dd, yyyy', 'en_US');
    final dateTime1 = DateTime(year, 1, 1);
    final dateTime2 = DateTime(year, 12, 31);
    return '${dtf1.format(dateTime1)} - ${dtf2.format(dateTime2)}';
  }

  // Helper function to set cell value and style
  void setCell(Sheet sheet, String cellIndex, String value, {CellStyle? style}) {
    var cell = sheet.cell(CellIndex.indexByString(cellIndex));
    cell.value = TextCellValue(value);
    if (style != null) {
      cell.cellStyle = style;
    }
  }

  void save(String title, Excel excel) async {
    final fileName = '$title.xlsx';
    final fileBytes = excel.save(fileName: fileName);
    // Save the Excel file
    if (!kIsWeb && fileBytes != null) {
      final directory = await getApplicationDocumentsDirectory();
      final path = '${directory.path}/$fileName';
      File(join(path))
        ..createSync(recursive: true)
        ..writeAsBytesSync(fileBytes);

      final params = ShareParams(
        text: title,
        files: [XFile(path)],
      );
      SharePlus.instance.share(params);
    }
  }
}
