import 'dart:io';
import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';

class ReportService {
  Future<void> exportToExcel(List<Map<String, dynamic>> users) async {
    final excel = Excel.createExcel();
    final sheet = excel['Users'];

    // Header
    sheet.appendRow([
      TextCellValue('Email'),
      TextCellValue('Role'),
    ]);

    // Data rows
    for (var user in users) {
      sheet.appendRow([
        TextCellValue(user['email'] ?? ''),
        TextCellValue(user['role'] ?? ''),
      ]);
    }

    // Save file
    final dir = await getApplicationDocumentsDirectory();
    final filePath = '${dir.path}/user_report.xlsx';
    final fileBytes = excel.encode();
    if (fileBytes != null) {
      File(filePath)
        ..createSync(recursive: true)
        ..writeAsBytesSync(fileBytes);
    }

    print(' Report saved at: $filePath');
  }
}
