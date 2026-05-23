import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Tema global inspirado en HBO Max (https://www.max.com/)
class AppTheme {
  AppTheme._();

  static const Color hboBlack = Color(0xFF000000);
  static const Color hboDark = Color(0xFF0A0A0A);
  static const Color hboSurface = Color(0xFF141414);
  static const Color hboCard = Color(0xFF1E1E1E);
  static const Color hboPurple = Color(0xFF9B4DFF);
  static const Color hboPurpleDark = Color(0xFF6B21A8);
  static const Color hboAccent = Color(0xFFC4A0FF);
  static const Color hboMuted = Color(0xFF8A8A8A);

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xCC000000), Color(0xFF000000)],
    stops: [0.35, 0.75, 1.0],
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFFB06BFF), Color(0xFF7C3AED), Color(0xFF5B21B6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient cardBorderGradient = LinearGradient(
    colors: [Color(0xFF9B4DFF), Color(0xFF4C1D95)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static TextStyle get fontTitulo =>
      GoogleFonts.bebasNeue(fontSize: 32, letterSpacing: 1.5, height: 1);

  static TextStyle get fontCuerpo =>
      GoogleFonts.openSans(fontSize: 14, height: 1.45);

  static TextStyle get fontEtiqueta => GoogleFonts.playfairDisplay(
        fontSize: 13,
        fontStyle: FontStyle.italic,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get fontMaxLogo =>
      GoogleFonts.bebasNeue(fontSize: 28, letterSpacing: 2, height: 1);

  static BoxDecoration get glassCard => BoxDecoration(
        color: hboCard.withValues(alpha: 0.85),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      );

  static ThemeData get theme {
    final base = ThemeData.dark(useMaterial3: true);
    return base.copyWith(
      scaffoldBackgroundColor: hboBlack,
      colorScheme: const ColorScheme.dark(
        primary: hboPurple,
        secondary: hboAccent,
        surface: hboSurface,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: false,
        titleTextStyle: fontMaxLogo.copyWith(color: Colors.white),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      cardTheme: CardThemeData(
        color: hboCard,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      dividerTheme: DividerThemeData(
        color: Colors.white.withValues(alpha: 0.08),
        thickness: 1,
      ),
      listTileTheme: const ListTileThemeData(
        iconColor: hboPurple,
        textColor: Colors.white,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: hboPurpleDark,
        contentTextStyle: fontCuerpo.copyWith(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      textTheme: TextTheme(
        headlineLarge: fontTitulo.copyWith(color: Colors.white),
        titleMedium: fontCuerpo.copyWith(
          color: Colors.white,
          fontWeight: FontWeight.w600,
          fontSize: 16,
        ),
        bodyMedium: fontCuerpo.copyWith(color: Colors.white70),
        labelLarge: fontEtiqueta.copyWith(color: hboAccent),
      ),
    );
  }
}
