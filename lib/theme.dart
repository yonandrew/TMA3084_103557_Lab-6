import 'package:flutter/material.dart';

const Color kPrimary = Color(0xFF1B4965);
const Color kAccent = Color(0xFFF4A261);
const Color kBackground = Color(0xFFF5F7FA);

ThemeData buildTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: kPrimary, primary: kPrimary, secondary: kAccent),
    scaffoldBackgroundColor: kBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: kPrimary,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        minimumSize: const Size.fromHeight(52),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
  );
}

/// Network image with a graceful fallback when offline.
Widget hotelImage(String seed, {double? height, double? width, BorderRadius? radius}) {
  return ClipRRect(
    borderRadius: radius ?? BorderRadius.zero,
    child: Image.network(
      'https://picsum.photos/seed/$seed/800/500',
      height: height,
      width: width,
      fit: BoxFit.cover,
      loadingBuilder: (c, child, p) => p == null
          ? child
          : Container(
              height: height,
              width: width,
              color: Colors.grey.shade300,
              child: const Center(child: CircularProgressIndicator()),
            ),
      errorBuilder: (c, e, s) => Container(
        height: height,
        width: width,
        color: kPrimary.withAlpha(40),
        child: const Center(child: Icon(Icons.hotel, size: 48, color: kPrimary)),
      ),
    ),
  );
}
