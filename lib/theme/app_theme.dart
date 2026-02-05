import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color pokedexRed = Color(0xFFD00000); // Rojo Kanto
  static const Color sensorBlue = Color(0xFF3B4CCA); // Azul Sensor
  static const Color indicatorYellow = Color(0xFFFFDE00); // Amarillo Alerta
  static const Color screenGreen = Color(0xFF506858); // LCD Retro

  static TextTheme get _textTheme => GoogleFonts.outfitTextTheme();

  static final colorSchemeLight = ColorScheme.fromSeed(
    seedColor: pokedexRed,
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    secondary: sensorBlue,
    tertiary: indicatorYellow,
    surface: const Color(0xFFFFF8F8),
  );

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,

      colorScheme: colorSchemeLight,

      textTheme: _textTheme,

      snackBarTheme: SnackBarThemeData(
        backgroundColor: colorSchemeLight.error,
        contentTextStyle: TextStyle(
          color: colorSchemeLight.onError,
        ),
      ),

      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: pokedexRed,
        foregroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 4,
      ),

      cardTheme: CardThemeData(
        elevation: 0,
        color: const Color(0xFFFFDAD6), // Un rojo muy pálido derivado
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        clipBehavior: Clip.antiAlias,
      ),

      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: sensorBlue,
        foregroundColor: Colors.white,
        shape: CircleBorder(),
      ),
    );
  }

  //*============================================================================
  // Dark Theme
  //*============================================================================

  static final colorSchemeDark = ColorScheme.fromSeed(
    seedColor: pokedexRed,
    brightness: Brightness.dark,
    dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
    secondary: const Color(0xFF8B9DFF),
    tertiary: indicatorYellow,
    surface: const Color(0xFF140C0C),
  );
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,

      colorScheme: colorSchemeDark,

      textTheme: _textTheme.apply(
        bodyColor: const Color(0xFFEEEEEE),
        displayColor: const Color(0xFFEEEEEE),
      ),

      snackBarTheme: SnackBarThemeData(
        backgroundColor: colorSchemeDark.error,
        contentTextStyle: TextStyle(
          color: colorSchemeDark.onError,
        ),
      ),

      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: Color(0xFF2C0404), // Borgoña profundo
        foregroundColor: Color(0xFFFFB4AB), // Rojo claro texto
        elevation: 0,
      ),

      scaffoldBackgroundColor: const Color(0xFF0A0505),
    );
  }
}
