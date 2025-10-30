import 'package:excel/excel.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class ReportService {
  Future<void> generateExcelReport() async {
    var excel = Excel.createExcel();
    Sheet sheet = excel['Report'];
    sheet.appendRow(["Name", "Email", "Role"]);
    sheet.appendRow(["Manju", "admin@gmail.com", "Admin"]);

    Directory? dir = await getExternalStorageDirectory();
    String outputFile = "${dir!.path}/user_report.xlsx";
    File(outputFile)
      ..createSync(recursive: true)
      ..writeAsBytesSync(excel.encode()!);
  }
}
