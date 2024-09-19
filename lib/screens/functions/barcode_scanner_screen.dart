import 'package:flutter/material.dart';

class BarcodeScannerScreen extends StatelessWidget {
  const BarcodeScannerScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Barcode Scanner'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Scan Barcodes',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Implement Barcode Scanning Functionality
              },
              child: const Text('Start Scanning'),
            ),
            Expanded(
              child: ListView(
                children: const [
                  // Display scanned barcode data here
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
