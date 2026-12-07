import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const bg = Color(0xFFFFF8F6);
  static const bg2 = Color(0xFFFFF1F3);
  static const rose = Color(0xFFE85D7A);
  static const roseDark = Color(0xFFD44A69);
  static const deep = Color(0xFF7A2442);
  static const blush = Color(0xFFFDE7EC);
  static const blush2 = Color(0xFFF9D7E1);
  static const gold = Color(0xFFD7A34A);
  static const goldSoft = Color(0xFFF7E8C8);
  static const ink = Color(0xFF3A1F2B);
  static const mute = Color(0xFF7E6973);
  static const line = Color(0xFFF1DCE3);
  static const paper = Color(0xFFFFFCF8);
  static const white = Colors.white;
}

const softShadow = [
  BoxShadow(color: Color(0x1A7A2442), blurRadius: 24, offset: Offset(0, 10)),
];

const heroShadow = [
  BoxShadow(color: Color(0x2E7A2442), blurRadius: 32, offset: Offset(0, 14)),
];

class AppText {
  static TextStyle title(double size,
          {Color color = AppColors.ink,
          FontWeight w = FontWeight.w700,
          double height = 1.15}) =>
      GoogleFonts.playfairDisplay(
          fontSize: size, fontWeight: w, color: color, height: height);

  static TextStyle hand(double size,
          {Color color = AppColors.ink, FontWeight w = FontWeight.w500}) =>
      GoogleFonts.dancingScript(
          fontSize: size, fontWeight: w, color: color, height: 1.3);

  static TextStyle signature(double size, {Color color = AppColors.rose}) =>
      GoogleFonts.greatVibes(fontSize: size, color: color, height: 1.1);

  static TextStyle body(double size,
          {Color color = AppColors.ink,
          FontWeight w = FontWeight.w400,
          double height = 1.45}) =>
      GoogleFonts.poppins(
          fontSize: size, fontWeight: w, color: color, height: height);
}

TextStyle letterStyle(int font, double size, Color color) {
  switch (font) {
    case 1:
      return GoogleFonts.playfairDisplay(
          fontSize: size * 0.74,
          color: color,
          height: 1.7,
          fontStyle: FontStyle.italic);
    case 2:
      return GoogleFonts.lora(fontSize: size * 0.72, color: color, height: 1.75);
    default:
      return GoogleFonts.dancingScript(
          fontSize: size, color: color, height: 1.45, fontWeight: FontWeight.w500);
  }
}

const letterColors = [AppColors.rose, AppColors.ink, Color(0xFFB07A2A)];

ThemeData buildTheme() {
  final base = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.rose,
      primary: AppColors.rose,
      secondary: AppColors.gold,
      surface: Colors.white,
    ),
    scaffoldBackgroundColor: AppColors.bg,
  );
  final text = GoogleFonts.poppinsTextTheme(base.textTheme)
      .apply(bodyColor: AppColors.ink, displayColor: AppColors.ink);
  return base.copyWith(
    textTheme: text,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: true,
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 74,
      backgroundColor: Colors.white.withOpacity(0.96),
      indicatorColor: AppColors.blush,
      surfaceTintColor: Colors.transparent,
      shadowColor: const Color(0x1A000000),
      elevation: 8,
      labelTextStyle: WidgetStateProperty.resolveWith((s) => GoogleFonts.poppins(
            fontSize: 11,
            fontWeight: s.contains(WidgetState.selected)
                ? FontWeight.w600
                : FontWeight.w500,
            color: s.contains(WidgetState.selected)
                ? AppColors.rose
                : AppColors.mute,
          )),
      iconTheme: WidgetStateProperty.resolveWith((s) => IconThemeData(
            size: 24,
            color: s.contains(WidgetState.selected)
                ? AppColors.rose
                : AppColors.mute,
          )),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.rose,
        foregroundColor: Colors.white,
        shape: const StadiumBorder(),
        textStyle: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.rose,
        side: const BorderSide(color: AppColors.rose, width: 1.4),
        shape: const StadiumBorder(),
        textStyle: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600),
      ),
    ),
  );
}

BoxDecoration glassCard([double r = 24]) => BoxDecoration(
      color: Colors.white.withOpacity(0.88),
      borderRadius: BorderRadius.circular(r),
      border: Border.all(color: Colors.white.withOpacity(0.9)),
      boxShadow: softShadow,
    );

LinearGradient romanticGradient({bool deep = false}) => LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: deep
          ? const [Color(0xFFBE4D6B), Color(0xFF7A2442)]
          : const [Color(0xFFF28AA6), Color(0xFFD85F7D)],
    );
