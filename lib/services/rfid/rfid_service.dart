import 'dart:io';

import 'package:excel/excel.dart'; // Excel handling
import 'package:path/path.dart'; // Path handling for file saving

class RFIDService {
  // Simulate start reading
  static Future<void> startReading(Function(String) onTagRead) async {
    // Simulate reading tags
    onTagRead('EPC1234567890');
    onTagRead('EPC0987654321');
    onTagRead('EPC5678901234');
  }

  // Stop reading (simulate)
  static Future<void> stopReading() async {
    // Add stop reading logic if needed
  }

  // Export the RFID data to an Excel file at the specified folder URI
  static Future<void> exportToExcelUri(
      Uri folderUri, String fileName, List<String> rfidResults) async {
    try {
      // Create a new Excel document
      var excel = Excel.createExcel();

      // Access the first sheet (Sheet1) of the Excel file
      Sheet sheetObject = excel['Sheet1'];

      // Add headers to the Excel file (EPC, Count, RSSI)
      sheetObject.appendRow([
        TextCellValue('EPC'),
        TextCellValue('Count'),
        TextCellValue('RSSI'),
      ]);

      // Add the RFID tag results to the Excel file
      for (var tag in rfidResults) {
        sheetObject.appendRow([
          TextCellValue(tag), // EPC value
          IntCellValue(
              1), // Example count value (can be modified to actual count)
          IntCellValue(70), // Example RSSI value (simulated for now)
        ]);
      }

      // Convert the folder URI path to a normal file system path
      String path = Uri.decodeFull(folderUri.path);
      String filePath = join(path, fileName);

      // Save the Excel file bytes
      List<int>? fileBytes = excel.save();

      // Write the Excel file to the specified path
      if (fileBytes != null) {
        File(filePath)
          ..createSync(recursive: true)
          ..writeAsBytesSync(fileBytes);
      } else {
        throw 'Error: Could not save the Excel file.';
      }
    } catch (e) {
      throw 'Error saving Excel file: $e';
    }
  }
}
