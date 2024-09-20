import 'package:assetsyncpro/services/rfid/rfid_service.dart'; // Import the RFID service
import 'package:file_picker/file_picker.dart'; // For folder selection
import 'package:flutter/material.dart';
import 'package:intl/intl.dart'; // For timestamp formatting

class RFIDReaderScreen extends StatefulWidget {
  const RFIDReaderScreen({Key? key}) : super(key: key);

  @override
  _RFIDReaderScreenState createState() => _RFIDReaderScreenState();
}

class _RFIDReaderScreenState extends State<RFIDReaderScreen> {
  final TextEditingController _fileNameController = TextEditingController();
  bool _isReading = false;
  List<String> _rfidResults = []; // Store RFID results here
  int totalTags = 0; // Track total tags
  int uniqueTags = 0; // Track unique tags
  Uri? _selectedFolderUri; // URI of the selected folder

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RFID Reader'),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Enter a name for the Excel file:',
                style: TextStyle(fontSize: 16),
              ),
              TextField(
                controller: _fileNameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter file name',
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Select folder to save file:',
                style: TextStyle(fontSize: 16),
              ),
              ElevatedButton(
                onPressed: _browseFolder,
                child: const Text('Browse'),
              ),
              Text(
                _selectedFolderUri?.toString() ?? 'No folder selected',
                style: const TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _exportToExcel,
                child: const Text('Export to Excel'),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _toggleReading,
                child: Text(_isReading ? 'Stop Reading' : 'Start Reading'),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    children: [
                      const Text('Number of tags'),
                      Text('$uniqueTags', style: const TextStyle(fontSize: 24)),
                    ],
                  ),
                  Column(
                    children: [
                      const Text('Total'),
                      Text('$totalTags', style: const TextStyle(fontSize: 24)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 16),
              _rfidResults.isEmpty
                  ? const Center(child: Text('No RFID tags found'))
                  : DataTable(
                      columns: const [
                        DataColumn(label: Text('EPC')),
                        DataColumn(label: Text('Count')),
                        DataColumn(label: Text('RSSI')),
                      ],
                      rows: _rfidResults
                          .map((tag) => DataRow(cells: [
                                DataCell(Text(tag)),
                                DataCell(Text('${_getTagCount(tag)}')),
                                DataCell(Text('${_getRSSI()}')),
                              ]))
                          .toList(),
                    ),
            ],
          ),
        ),
      ),
    );
  }

  // Toggle RFID reading state
  void _toggleReading() {
    setState(() {
      _isReading = !_isReading;
    });
    if (_isReading) {
      // Simulate test RFID data for export purposes
      List<String> testTags = [
        'EPC1234567890',
        'EPC0987654321',
        'EPC5678901234'
      ];
      for (String tag in testTags) {
        _onRFIDRead(tag); // Call the read method with test tags
      }
    } else {
      RFIDService.stopReading();
    }
  }

  // Callback for when an RFID tag is read
  void _onRFIDRead(String tag) {
    setState(() {
      _rfidResults.add(tag);
      totalTags++;
      uniqueTags = _rfidResults.toSet().length; // Calculate unique tags
    });
  }

  // Export the RFID results to an Excel file
  Future<void> _exportToExcel() async {
    String fileName = _fileNameController.text.trim();
    if (fileName.isEmpty) {
      _showErrorDialog('Please enter a file name');
      return;
    }

    // Clean file name: replace whitespaces and special characters with underscores
    fileName = fileName.replaceAll(RegExp(r'\W+'), '_');

    // Add timestamp to the file name
    String timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    String fullFileName = 'RFID_${fileName}_$timestamp.xlsx';

    // Ensure folder is selected
    if (_selectedFolderUri == null) {
      _showErrorDialog('Please select a folder to save the file.');
      return;
    }

    try {
      // Export data to the Excel file using SAF (Storage Access Framework)
      await RFIDService.exportToExcelUri(
          _selectedFolderUri!, fullFileName, _rfidResults);
      _showInfoDialog('RFID data successfully exported.');
    } catch (e) {
      _showErrorDialog('Failed to export data: $e');
      print('Error exporting data: $e');
    }
  }

  // Browse for folder
  Future<void> _browseFolder() async {
    try {
      String? uri = await FilePicker.platform.getDirectoryPath();
      if (uri != null) {
        setState(() {
          _selectedFolderUri = Uri.parse(uri);
        });
      }
    } catch (e) {
      _showErrorDialog('Error selecting folder: $e');
    }
  }

  // Get tag count for specific tag
  int _getTagCount(String tag) {
    return _rfidResults.where((t) => t == tag).length;
  }

  // Simulate RSSI
  int _getRSSI() {
    return 70 + _rfidResults.length % 10; // Simulated RSSI value
  }

  // Method to show an error dialog
  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Error'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }

  // Method to show an info dialog (for success messages)
  void _showInfoDialog(String message) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Success'),
          content: Text(message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('OK'),
            ),
          ],
        );
      },
    );
  }
}
