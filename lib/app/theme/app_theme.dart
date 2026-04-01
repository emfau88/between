import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'typography.dart';

abstract final class AppTheme {
  static ThemeData light() {
    final scheme =
        ColorScheme.fromSeed(
          seedColor: AppColors.primaryAccent,
          brightness: Brightness.dark,
          surface: AppColors.background,
        ).copyWith(
          primary: AppColors.primaryAccent,
          secondary: AppColors.secondaryAccent,
          surface: AppColors.background,
          onSurface: AppColors.textPrimary,
          outline: AppColors.cardBorder,
          outlineVariant: AppColors.cardBorder,
          primaryContainer: const Color(0x26C084F5),
          onPrimaryContainer: AppColors.textPrimary,
        );
    final textTheme = GoogleFonts.plusJakartaSansTextTheme(
      AppTypography.textTheme(AppColors.textPrimary),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: scheme,
      scaffoldBackgroundColor: const Color(0xFF080412),
      textTheme: textTheme,
      appBarTheme: AppBarTheme(
        centerTitle: false,
        backgroundColor: AppColors.transparent,
        elevation: 0,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 14,
          fontWeight: FontWeight.w500,
          color: Color(0xFFE9D5FF),
        ),
        iconTheme: IconThemeData(color: AppColors.textSecondary),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        margin: EdgeInsets.zero,
        color: const Color(0x14FFFFFF),
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cardBackground,
        labelStyle: const TextStyle(
          color: AppColors.textSecondary,
          fontSize: 13,
        ),
        hintStyle: const TextStyle(color: AppColors.textMuted, fontSize: 13),
        border: _inputBorder(),
        enabledBorder: _inputBorder(),
        focusedBorder: _inputBorder(color: AppColors.primaryAccent),
        errorBorder: _inputBorder(color: Color(0xFFEF4444)),
        focusedErrorBorder: _inputBorder(color: Color(0xFFEF4444)),
      ),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: AppColors.primaryAccent,
        selectionColor: Color(0x66C084F5),
        selectionHandleColor: AppColors.primaryAccent,
      ),
      dropdownMenuTheme: const DropdownMenuThemeData(),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: AppColors.cta,
          foregroundColor: AppColors.white,
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: AppColors.white,
          ),
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          elevation: 0,
        ),
      ),
      canvasColor: const Color(0xFF080412),
      splashFactory: InkRipple.splashFactory,
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppColors.primaryAccent;
          }

          return AppColors.cardBackground;
        }),
        side: const BorderSide(color: AppColors.cardBorder, width: 0.5),
      ),
      dividerColor: AppColors.cardBorder,
    );
  }

  static ThemeData dark() {
    return light().copyWith(brightness: Brightness.dark);
  }

  static OutlineInputBorder _inputBorder({Color color = AppColors.cardBorder}) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(12),
      borderSide: BorderSide(color: color, width: 0.5),
    );
  }
}
