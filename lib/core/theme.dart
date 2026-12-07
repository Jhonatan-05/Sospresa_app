import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bg = Color(0xFFFFF7F5);
  static const rose = Color(0xFFE8577D);
  static const deep = Color(0xFF8E2A4B);
  static const blush = Color(0xFFFDE3EA);
  static const gold = Color(0xFFD9A441);
  static const ink = Color(0xFF3A1F2B);
  static const mute = Color(0xFF8A6F7B);
  static const line = Color(0xFFF3D9E0);
  static const paper = Color(0xFFFFFDF8);
}

const softShadow = [
  BoxShadow(color: Color(0x228E2A4B), blurRadius: 24, offset: Offset(0, 8)),
];

class AppText {
  static TextStyle title(double size,
          {Color color = AppColors.ink, FontWeight w = FontWeight.w600}) =>
      GoogleFonts.playfairDisplay(
          fontSize: size, fontWeight: w, color: color, height: 1.2);

  static TextStyle hand(double size,
          {Color color = AppColors.ink, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.dancingScript(
          fontSize: size, fontWeight: w, color: color, height: 1.35);

  static TextStyle signature(double size, {Color color = AppColors.rose}) =>
      GoogleFonts.greatVibes(fontSize: size, color: color);

  static TextStyle body(double size,
          {Color color = AppColors.ink, FontWeight w = FontWeight.w400}) =>
      GoogleFonts.poppins(fontSize: size, fontWeight: w, color: color);
}

/// 0 = manuscrita, 1 = elegante, 2 = clásica
TextStyle letterStyle(int font, double size, Color color) {
  switch (font) {
    case 1:
      return GoogleFonts.playfairDisplay(
          fontSize: size * 0.72,
          color: color,
          height: 1.6,
          fontStyle: FontStyle.italic);
    case 2:
      return GoogleFonts.lora(fontSize: size * 0.7, color: color, height: 1.6);
    default:
      return GoogleFonts.dancingScript(
          fontSize: size,
          color: color,
          height: 1.4,
          fontWeight: FontWeight.w500);
  }
}

const letterColors = [AppColors.rose, AppColors.ink, AppColors.gold];

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.rose, primary: AppColors.rose),
    scaffoldBackgroundColor: AppColors.bg,
  );
  return base.copyWith(
    textTheme: GoogleFonts.poppinsTextTheme(base.textTheme)
        .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      indicatorColor: AppColors.blush,
      labelTextStyle: WidgetStateProperty.resolveWith((s) => GoogleFonts.poppins(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: s.contains(WidgetState.selected)
                ? AppColors.rose
                : AppColors.mute,
          )),
      iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
            color: s.contains(WidgetState.selected)
                ? AppColors.rose
                : AppColors.mute,
          )),
    ),
  );
}
