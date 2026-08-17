// lib/app/theme_data.dart
import 'package:flutter/material.dart';

class AppThemes {
  // ==========================================
  // ১. মডার্ন ও ক্লিন লাইট থিম (Premium Light Theme)
  // ==========================================
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: const Color(0xFF006B4D), // সিগনেচার ডিপ গ্রিন
      scaffoldBackgroundColor: const Color(0xFFF4F7F5), // সফট অফ-হোয়াইট ব্যাকগ্রাউন্ড
      cardColor: Colors.white,

      // অ্যাপবার কনফিগারেশন
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF006B4D),
        foregroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        actionsIconTheme: IconThemeData(color: Colors.white),
      ),

      // সম্পূর্ণ কালার স্কিম ম্যানেজমেন্ট
      colorScheme: const ColorScheme.light(
        primary: Color(0xFF006B4D),
        secondary: Color(0xFF008763),
        surface: Colors.white,
        onPrimary: Colors.white,
        onSurface: Color(0xFF1A1C19), // গাঢ় টেক্সট কালার
        onSurfaceVariant: Color(0xFF424942), // সাব-টাইটেল টেক্সট কালার
      ),

      // গ্লোবাল টেক্সট থিম
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Color(0xFF1A1C19), fontSize: 16),
        bodyMedium: TextStyle(color: Color(0xFF424942), fontSize: 14),
        titleMedium: TextStyle(color: Color(0xFF1A1C19), fontWeight: FontWeight.bold),
      ),
    );
  }

  // ==========================================
  // ২. আল্ট্রা-মডার্ন ডার্ক থিম (Amoled Slate Dark Theme)
  // ==========================================
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF00E699), // নিয়ন ক্রিস্প গ্রিন (ডার্ক মোডের জন্য বেস্ট)
      scaffoldBackgroundColor: const Color(0xFF0A0F0D), // প্রিমিয়াম ডার্ক ওশেন ব্যাকগ্রাউন্ড
      cardColor: const Color(0xFF131A17), // কার্ডের জন্য স্লেট ব্ল্যাক-গ্রিন ওশেন

      // ডার্ক মোড অ্যাপবার কনফিগারেশন
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF131A17),
        foregroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        actionsIconTheme: IconThemeData(color: Colors.white),
      ),

      // ডার্ক মোড কালার স্কিম
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF00E699),
        secondary: Color(0xFF00B377),
        surface: Color(0xFF131A17),
        onPrimary: Color(0xFF002014),
        onSurface: Color(0xFFE2E3DE), // উজ্জ্বল সাদা-ধূসর টেক্সট
        onSurfaceVariant: Color(0xFFC2C9C1),
      ),

      // গ্লোবাল ডার্ক টেক্সট থিম
      textTheme: const TextTheme(
        bodyLarge: TextStyle(color: Color(0xFFE2E3DE), fontSize: 16),
        bodyMedium: TextStyle(color: Color(0xFFC2C9C1), fontSize: 14),
        titleMedium: TextStyle(color: Color(0xFFE2E3DE), fontWeight: FontWeight.bold),
      ),
    );
  }
}