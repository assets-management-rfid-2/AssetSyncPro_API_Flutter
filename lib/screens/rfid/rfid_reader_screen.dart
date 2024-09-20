import 'package:assetsyncpro/services/rfid/rfid_service.dart'; // Import the RFID service
import 'package:flutter/material.dart';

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
                'Enter a name for the Excel file to export RFID tags:',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 8),

              TextField(
                controller: _fileNameController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter Excel file name',
                ),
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

              // Scan Information: Number of tags and total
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

              // Table to Display RFID Results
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
      RFIDService.startReading(_onRFIDRead);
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
  void _exportToExcel() {
    String fileName = _fileNameController.text.trim();
    if (fileName.isNotEmpty) {
      RFIDService.exportToExcel(fileName, _rfidResults);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('RFID data exported to $fileName.xlsx')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a file name')),
      );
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
}
