import 'package:flutter/material.dart';

class RFIDReaderScreen extends StatelessWidget {
  const RFIDReaderScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RFID Reader'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Scan RFID Tags',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Implement RFID Reading Functionality
              },
              child: const Text('Start Scanning'),
            ),
            Expanded(
              child: ListView(
                children: const [
                  // Display scanned RFID data here
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
