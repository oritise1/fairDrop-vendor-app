import 'package:flutter/material.dart';

class FairDropColors {
  static const Color primaryOrange = Color(0xFFFF6B00);
  static const Color secondaryGreen = Color(0xFF2A9D8F);
  static const Color deepCharcoal = Color(0xFF264653);
  static const Color creamBackground = Color(0xFFFEFAE0);
  static const Color errorRed = Color(0xFFD90429);
  static const Color warningAmber = Color(0xFFFFC300);
  static const Color surfaceWhite = Colors.white;
}

class FairDropVendorTheme {
  // Alias for lightTheme to match your main.dart call
  static ThemeData get lightTheme => vendorTheme;

  static ThemeData get vendorTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: FairDropColors.primaryOrange,
      scaffoldBackgroundColor: Colors.white,
      
      colorScheme: ColorScheme.fromSeed(
        seedColor: FairDropColors.primaryOrange,
        primary: FairDropColors.primaryOrange,
        secondary: FairDropColors.secondaryGreen,
        surface: Colors.white,
        error: FairDropColors.errorRed,
      ),

      // Professional AppBar style
      appBarTheme: const AppBarTheme(
        backgroundColor: FairDropColors.primaryOrange,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),

      // Card style for orders and menu items
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 2,
        shadowColor: Colors.black.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: Colors.grey.shade100),
        ),
      ),

      // Input Decoration for menu editing and login
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide: const BorderSide(color: FairDropColors.primaryOrange, width: 2),
        ),
      ),

      // TabBar style for Order management
      tabBarTheme: const TabBarThemeData(
        labelColor: Colors.white,
        unselectedLabelColor: Colors.white70,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(color: Colors.white, width: 3),
        ),
      ),

      // Button styles
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: FairDropColors.primaryOrange,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 50),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
          textStyle: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}