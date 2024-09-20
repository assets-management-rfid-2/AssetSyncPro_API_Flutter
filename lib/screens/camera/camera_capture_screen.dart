import 'package:flutter/material.dart';

class AssetCaptureScreen extends StatelessWidget {
  const AssetCaptureScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Capture Asset'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            const Text(
              'Capture Asset Image',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Implement Image Capture Functionality
              },
              child: const Text('Take Picture'),
            ),
            // Display captured image here
          ],
        ),
      ),
    );
  }
}
