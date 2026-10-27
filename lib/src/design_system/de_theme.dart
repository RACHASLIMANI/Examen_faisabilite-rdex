import 'package:flutter/material.dart';

import 'status_colors.dart';
import 'tokens.dart';

const String kDeFontSans = 'IBMPlexSans';
const String kDeFontMono = 'IBMPlexMono';

/// IBM Plex has no Arabic glyphs: Arabic text falls back to the platform font.
const List<String> _fallback = ['Roboto', 'Noto Sans Arabic', 'sans-serif'];

ThemeData buildDeLightTheme() => _build(
      brightness: Brightness.light,
      scheme: const ColorScheme(
        brightness: Brightness.light,
        primary: DePalette.accent,
        onPrimary: Colors.white,
        primaryContainer: DePalette.accentSoft,
        onPrimaryContainer: DePalette.accentInk,
        secondary: DePalette.ink1,
        onSecondary: Colors.white,
        secondaryContainer: DePalette.surfaceMuted,
        onSecondaryContainer: DePalette.ink1,
        tertiary: DePalette.ink2,
        onTertiary: Colors.white,
        error: Color(0xFFB42318),
        onError: Colors.white,
        errorContainer: Color(0xFFFDECEA),
        onErrorContainer: Color(0xFF912018),
        surface: DePalette.surface,
        onSurface: DePalette.ink1,
        onSurfaceVariant: DePalette.ink2,
        surfaceContainerLowest: DePalette.surface,
        surfaceContainerLow: DePalette.surfaceSunken,
        surfaceContainer: DePalette.background,
        surfaceContainerHigh: DePalette.surfaceMuted,
        surfaceContainerHighest: DePalette.surfaceMuted,
        outline: DePalette.lineStrong,
        outlineVariant: DePalette.line,
        shadow: Color(0x1F121721),
        scrim: Color(0x66000000),
        inverseSurface: DePalette.ink1,
        onInverseSurface: Colors.white,
        inversePrimary: Color(0xFFAFC8FA),
      ),
      background: DePalette.background,
      ink3: DePalette.ink3,
      status: DeStatusColors.light,
    );

ThemeData buildDeDarkTheme() => _build(
      brightness: Brightness.dark,
      scheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: DePalette.darkAccent,
        onPrimary: Color(0xFF0B1E44),
        primaryContainer: DePalette.darkAccentSoft,
        onPrimaryContainer: Color(0xFFAFC8FA),
        secondary: DePalette.darkInk1,
        onSecondary: DePalette.darkBackground,
        secondaryContainer: DePalette.darkSurfaceMuted,
        onSecondaryContainer: DePalette.darkInk1,
        tertiary: DePalette.darkInk2,
        onTertiary: DePalette.darkBackground,
        error: Color(0xFFF4A8A0),
        onError: Color(0xFF3D1714),
        errorContainer: Color(0xFF3D1714),
        onErrorContainer: Color(0xFFF4A8A0),
        surface: DePalette.darkSurface,
        onSurface: DePalette.darkInk1,
        onSurfaceVariant: DePalette.darkInk2,
        surfaceContainerLowest: DePalette.darkBackground,
        surfaceContainerLow: DePalette.darkSurfaceSunken,
        surfaceContainer: DePalette.darkBackground,
        surfaceContainerHigh: DePalette.darkSurfaceMuted,
        surfaceContainerHighest: DePalette.darkSurfaceMuted,
        outline: DePalette.darkLineStrong,
        outlineVariant: DePalette.darkLine,
        shadow: Color(0x66000000),
        scrim: Color(0x99000000),
        inverseSurface: DePalette.darkInk1,
        onInverseSurface: DePalette.darkBackground,
        inversePrimary: DePalette.accent,
      ),
      background: DePalette.darkBackground,
      ink3: DePalette.darkInk3,
      status: DeStatusColors.dark,
    );

ThemeData _build({
  required Brightness brightness,
  required ColorScheme scheme,
  required Color background,
  required Color ink3,
  required DeStatusColors status,
}) {
  final text = _textTheme(scheme.onSurface, scheme.onSurfaceVariant, ink3);
  const controlShape =
      RoundedRectangleBorder(borderRadius: DeRadius.controlAll);

  OutlineInputBorder inputBorder(Color color, [double width = 1]) =>
      OutlineInputBorder(
        borderRadius: DeRadius.controlAll,
        borderSide: BorderSide(color: color, width: width),
      );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    colorScheme: scheme,
    scaffoldBackgroundColor: background,
    fontFamily: kDeFontSans,
    fontFamilyFallback: _fallback,
    textTheme: text,
    extensions: [status],
    materialTapTargetSize: MaterialTapTargetSize.padded,
    visualDensity: VisualDensity.standard,
    splashFactory: InkSparkle.splashFactory,
    iconTheme: IconThemeData(color: scheme.onSurface, size: 22),
    dividerTheme: DividerThemeData(color: status.line, thickness: 1, space: 1),
    appBarTheme: AppBarTheme(
      backgroundColor: background,
      foregroundColor: scheme.onSurface,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleSpacing: DeSpace.xs,
      titleTextStyle: text.titleLarge,
    ),
    cardTheme: CardThemeData(
      color: scheme.surface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: DeRadius.cardAll,
        side: BorderSide(color: status.line),
      ),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(64, 52),
        padding: const EdgeInsets.symmetric(horizontal: DeSpace.xl),
        shape: controlShape,
        textStyle: text.labelLarge,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(64, 52),
        padding: const EdgeInsets.symmetric(horizontal: DeSpace.lg),
        shape: controlShape,
        side: BorderSide(color: status.lineStrong),
        foregroundColor: scheme.onSurface,
        textStyle: text.labelLarge,
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        minimumSize: const Size(48, kDeMinTouchTarget),
        shape: controlShape,
        textStyle: text.labelLarge,
      ),
    ),
    iconButtonTheme: IconButtonThemeData(
      style: IconButton.styleFrom(
        minimumSize: const Size.square(kDeMinTouchTarget),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: scheme.primary,
      foregroundColor: scheme.onPrimary,
      elevation: 2,
      shape: const RoundedRectangleBorder(borderRadius: DeRadius.cardAll),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surface,
      floatingLabelBehavior: FloatingLabelBehavior.never,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 14,
      ),
      hintStyle: text.bodyMedium?.copyWith(color: ink3),
      border: inputBorder(status.lineStrong),
      enabledBorder: inputBorder(status.lineStrong),
      focusedBorder: inputBorder(scheme.primary, 1.6),
      errorBorder: inputBorder(scheme.error),
      focusedErrorBorder: inputBorder(scheme.error, 1.6),
      errorStyle: text.labelSmall?.copyWith(color: scheme.error),
    ),
    chipTheme: ChipThemeData(
      shape: const StadiumBorder(),
      side: BorderSide(color: status.lineStrong),
      backgroundColor: scheme.surface,
      selectedColor: scheme.secondary,
      checkmarkColor: scheme.onSecondary,
      showCheckmark: false,
      labelStyle: text.labelMedium?.copyWith(color: scheme.onSurface),
      secondaryLabelStyle: text.labelMedium?.copyWith(
        color: scheme.onSecondary,
        fontWeight: FontWeight.w600,
      ),
      padding: const EdgeInsets.symmetric(horizontal: DeSpace.sm),
    ),
    segmentedButtonTheme: SegmentedButtonThemeData(
      style: ButtonStyle(
        minimumSize: const WidgetStatePropertyAll(Size(48, 44)),
        shape: const WidgetStatePropertyAll(controlShape),
        side: WidgetStatePropertyAll(BorderSide(color: status.lineStrong)),
        backgroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? scheme.secondary
              : scheme.surface,
        ),
        foregroundColor: WidgetStateProperty.resolveWith(
          (s) => s.contains(WidgetState.selected)
              ? scheme.onSecondary
              : scheme.onSurface,
        ),
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      height: 72,
      elevation: 0,
      backgroundColor: scheme.surface,
      indicatorColor: scheme.primaryContainer,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (s) => text.labelSmall?.copyWith(
          color: s.contains(WidgetState.selected)
              ? scheme.onSurface
              : scheme.onSurfaceVariant,
          fontWeight: s.contains(WidgetState.selected)
              ? FontWeight.w600
              : FontWeight.w500,
        ),
      ),
    ),
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: scheme.surface,
      indicatorColor: scheme.primaryContainer,
      selectedLabelTextStyle: text.labelMedium?.copyWith(
        color: scheme.onSurface,
        fontWeight: FontWeight.w600,
      ),
      unselectedLabelTextStyle: text.labelMedium,
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(DeRadius.dialog),
      ),
      titleTextStyle: text.titleLarge,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: scheme.surface,
      showDragHandle: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(DeRadius.dialog),
        ),
      ),
    ),
    snackBarTheme: SnackBarThemeData(
      behavior: SnackBarBehavior.floating,
      backgroundColor: scheme.inverseSurface,
      contentTextStyle: text.bodyMedium?.copyWith(
        color: scheme.onInverseSurface,
      ),
      shape: const RoundedRectangleBorder(borderRadius: DeRadius.controlAll),
    ),
    listTileTheme: const ListTileThemeData(
      shape: RoundedRectangleBorder(borderRadius: DeRadius.controlAll),
      minVerticalPadding: DeSpace.sm,
    ),
    progressIndicatorTheme: ProgressIndicatorThemeData(
      color: scheme.primary,
      linearTrackColor: status.line,
    ),
  );
}

TextTheme _textTheme(Color ink1, Color ink2, Color ink3) {
  TextStyle s(
    double size,
    FontWeight weight,
    Color color, {
    double? height,
    double? spacing,
  }) =>
      TextStyle(
        fontFamily: kDeFontSans,
        fontFamilyFallback: _fallback,
        fontSize: size,
        fontWeight: weight,
        color: color,
        height: height,
        letterSpacing: spacing,
      );

  return TextTheme(
    displaySmall: s(32, FontWeight.w600, ink1, height: 1.15, spacing: -0.6),
    headlineMedium: s(28, FontWeight.w600, ink1, spacing: -0.4),
    headlineSmall: s(24, FontWeight.w600, ink1, spacing: -0.3),
    titleLarge: s(20, FontWeight.w600, ink1, spacing: -0.2),
    titleMedium: s(17, FontWeight.w600, ink1),
    titleSmall: s(15, FontWeight.w600, ink1),
    bodyLarge: s(16, FontWeight.w400, ink1, height: 1.45),
    bodyMedium: s(15, FontWeight.w400, ink1, height: 1.45),
    bodySmall: s(13, FontWeight.w400, ink2, height: 1.4),
    labelLarge: s(15, FontWeight.w600, ink1),
    labelMedium: s(13, FontWeight.w500, ink2),
    labelSmall: s(12, FontWeight.w500, ink3),
  );
}

/// Monospace style for identifiers, codes and coordinates.
TextStyle deMono(BuildContext context, {double size = 12, Color? color}) =>
    TextStyle(
      fontFamily: kDeFontMono,
      fontSize: size,
      fontWeight: FontWeight.w500,
      color: color ?? Theme.of(context).colorScheme.onSurfaceVariant,
    );
