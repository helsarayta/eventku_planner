import 'package:flutter/material.dart';

// Kumpulan warna yang dipakai di seluruh aplikasi
class AppColors {
  static const Color latar = Color(0xFF0B0E17);
  static const Color kartu = Color(0xFF161A26);
  static const Color kartu2 = Color(0xFF1F2433);
  static const Color aksen = Color(0xFF3D7BFF);
  static const Color aksen2 = Color(0xFF00D1FF);
  static const Color pink = Color(0xFFFF4D8D);
  static const Color teksRedup = Color(0xFF8A90A6);
}

class AppTheme {
  static ThemeData get gelap {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: 'PlusJakartaSans',
      scaffoldBackgroundColor: AppColors.latar,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.aksen,
        brightness: Brightness.dark,
        primary: AppColors.aksen,
        surface: AppColors.latar,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.latar,
        surfaceTintColor: Colors.transparent,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontSize: 20,
          fontWeight: FontWeight.w800,
          color: Colors.white,
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.kartu,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: AppColors.kartu,
        selectedItemColor: AppColors.aksen2,
        unselectedItemColor: AppColors.teksRedup,
        selectedLabelStyle: TextStyle(fontWeight: FontWeight.w700),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.kartu,
        selectedColor: AppColors.aksen,
        side: BorderSide.none,
        showCheckmark: false,
        labelStyle: TextStyle(
          fontFamily: 'PlusJakartaSans',
          fontWeight: FontWeight.w600,
        ),
        shape: StadiumBorder(),
      ),
    );
  }
}
