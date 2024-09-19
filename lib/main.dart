import 'package:flutter/material.dart';
import 'package:assetsyncpro/screens/splash_screen.dart';
import 'package:assetsyncpro/screens/home_screen.dart';
import 'package:assetsyncpro/screens/functions/rfid_reader_screen.dart';
import 'package:assetsyncpro/screens/functions/barcode_scanner_screen.dart';
import 'package:assetsyncpro/screens/functions/asset_capture_screen.dart';
import 'package:assetsyncpro/screens/functions/export_data_screen.dart';
import 'package:assetsyncpro/screens/functions/settings_screen.dart';
import 'package:assetsyncpro/screens/functions/qr_scanner_screen.dart';
import 'package:assetsyncpro/screens/functions/nfc_reader_screen.dart';
// Import the newly created screens
import 'package:assetsyncpro/screens/products_screen.dart';
import 'package:assetsyncpro/screens/events_screen.dart';
import 'package:assetsyncpro/screens/services_screen.dart';
import 'package:assetsyncpro/screens/clients_screen.dart';
import 'package:assetsyncpro/screens/solutions_screen.dart';
import 'package:assetsyncpro/screens/about_us_screen.dart';
import 'package:assetsyncpro/screens/contact_us_screen.dart';
import 'package:assetsyncpro/screens/help_screen.dart';

void main() {
  runApp(const AssetSyncProApp());
}

class AssetSyncProApp extends StatelessWidget {
  const AssetSyncProApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Asset Sync Pro',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(), // Set the splash screen as the initial screen
      routes: {
        '/rfid': (context) => const RFIDReaderScreen(),
        '/barcode': (context) => const BarcodeScannerScreen(),
        '/qrscanner': (context) => const QRScannerScreen(),
        '/nfcreader': (context) => const NFCReaderScreen(),
        '/capture': (context) => const AssetCaptureScreen(),
        '/export': (context) => const ExportDataScreen(),
        '/sync': (context) => const SettingsScreen(),
        '/contact': (context) => const ContactUsScreen(),
        '/about': (context) => AboutUsScreen(),
        '/products': (context) => const ProductsScreen(),
        '/events': (context) => const EventsScreen(),
        '/services': (context) => const ServicesScreen(),
        '/clients': (context) => const ClientsScreen(),
        '/solutions': (context) => const SolutionsScreen(),
        '/help': (context) => const HelpScreen(),
      },
    );
  }
}