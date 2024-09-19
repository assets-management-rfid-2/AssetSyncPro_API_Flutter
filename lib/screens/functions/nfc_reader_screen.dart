import 'package:flutter/material.dart';

class NFCReaderScreen extends StatelessWidget {
  const NFCReaderScreen({super.key});

  // Placeholder method for NFC reading action
  void _readNFC() {
    // Implement your NFC reading logic here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('NFC Reader'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: _readNFC,
          child: const Text('Read NFC'),
        ),
      ),
    );
  }
}
