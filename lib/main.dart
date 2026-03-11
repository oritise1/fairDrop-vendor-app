import 'package:fairdrop_vendor_app/themes/splash_screen.dart';
import 'package:flutter/material.dart';
import 'themes/vendor_theme.dart';

void main() {
  runApp(const FairDropVendorApp());
}

class FairDropVendorApp extends StatelessWidget {
  const FairDropVendorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FairDrop Vendor',
      debugShowCheckedModeBanner: false,
      // Applying the custom business theme
      theme: FairDropVendorTheme.lightTheme,
      // The app starts at the Login Screen
      home: const VendorSplashScreen(),
    );
  }
}