import 'package:flutter/material.dart';

/// Shared brand colors and Material themes for both display modes.
abstract final class MuniPalette {
  static const navy = Color(0xFF17324D);
  static const canvas = Color(0xFFF2F6FA);
  static const muted = Color(0xFF69798A);
}

class MuniFindTheme {
  const MuniFindTheme._();

  static ThemeData get data => _build(Brightness.light);
  static ThemeData get darkData => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;
    final surface = isDark ? const Color(0xFF152233) : Colors.white;
    final foreground = isDark ? const Color(0xFFE7EDF5) : MuniPalette.navy;
    final primary = isDark ? const Color(0xFF8ABCF1) : MuniPalette.navy;
    final colorScheme = ColorScheme.fromSeed(
      seedColor: MuniPalette.navy,
      brightness: brightness,
      primary: primary,
      onPrimary: isDark ? const Color(0xFF10243A) : Colors.white,
      secondary: isDark ? const Color(0xFF72D4C5) : const Color(0xFF147F82),
      surface: surface,
      onSurface: foreground,
      onSurfaceVariant: isDark ? const Color(0xFFB4C1CF) : MuniPalette.muted,
      outlineVariant: isDark
          ? const Color(0xFF35485B)
          : const Color(0xFFDCE4EC),
    );
    final textTheme = ThemeData(
      useMaterial3: true,
      brightness: brightness,
    ).textTheme.apply(bodyColor: foreground, displayColor: foreground);

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: isDark
          ? const Color(0xFF0D1724)
          : MuniPalette.canvas,
      appBarTheme: AppBarTheme(
        backgroundColor: surface,
        foregroundColor: foreground,
        elevation: 0,
        surfaceTintColor: surface,
        titleTextStyle: textTheme.titleLarge?.copyWith(
          color: foreground,
          fontWeight: FontWeight.w800,
        ),
      ),
      textTheme: textTheme,
      iconTheme: IconThemeData(color: colorScheme.onSurfaceVariant),
      dividerColor: colorScheme.outlineVariant,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: surface,
        hintStyle: TextStyle(color: colorScheme.onSurfaceVariant),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.outlineVariant),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: surface,
        indicatorColor: colorScheme.primary.withValues(alpha: 0.14),
        labelTextStyle: WidgetStatePropertyAll(
          TextStyle(color: foreground, fontSize: 12),
        ),
      ),
      popupMenuTheme: PopupMenuThemeData(color: surface),
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: surface,
        surfaceTintColor: surface,
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? const Color(0xFF28394B) : MuniPalette.navy,
        contentTextStyle: const TextStyle(color: Colors.white),
      ),
    );
  }
}
