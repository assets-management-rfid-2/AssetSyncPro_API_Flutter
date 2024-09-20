import 'package:flutter/services.dart';
import 'package:excel/excel.dart';
import 'dart:io';

class RFIDService {
  static const MethodChannel _channel = MethodChannel('dev.ftbp.rfid/reader');

  // Start reading RFID tags
  static void startReading(Function(String) onRFIDRead) async {
    try {
      String tag = await _channel.invokeMethod('startReading');
      onRFIDRead(tag);  // Call the callback when a tag is read
    } on PlatformException catch (e) {
      print("Error starting RFID reading: ${e.message}");
    }
  }

  // Stop reading RFID tags
  static void stopReading() async {
    try {
      await _channel.invokeMethod('stopReading');
    } on PlatformException catch (e) {
      print("Error stopping RFID reading: ${e.message}");
    }
  }

  // Export RFID results to an Excel file
  static void exportToExcel(String fileName, List<String> rfidResults) {
    var excel = Excel.createExcel();
    Sheet sheetObject = excel['RFID Data'];

    // Add header row using TextCellValue for each cell
    sheetObject.appendRow([
      TextCellValue('EPC'),
      TextCellValue('Count'),
      TextCellValue('RSSI'),
    ]);

    // Add RFID results
    for (String tag in rfidResults) {
      // Simulated count and RSSI for now (you should fetch these from the SDK)
      sheetObject.appendRow([
        TextCellValue(tag),
        IntCellValue(1), // Simulated count
        IntCellValue(75), // Simulated RSSI
      ]);
    }

    // Save the file to device storage
    var fileBytes = excel.save();
    File("/storage/emulated/0/$fileName.xlsx")
      ..createSync(recursive: true)
      ..writeAsBytesSync(fileBytes!);
  }
}
