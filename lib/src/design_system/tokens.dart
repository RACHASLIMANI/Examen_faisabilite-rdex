import 'package:flutter/material.dart';

/// Raw palette. Only the theme builders read these constants; widgets must go
/// through `Theme.of(context).colorScheme` or [DeStatusColors] so that light
/// and dark themes stay consistent.
abstract final class DePalette {
  // Light neutrals — aligned on the Dima_app visual reference.
  static const background = Color(0xFFF5F6F8);
  static const dashboardBackground = Color(0xFFF4F4F4);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFEEF0F3);
  static const surfaceSunken = Color(0xFFF7F8FA);
  static const line = Color(0xFFE3E6EB);
  static const lineStrong = Color(0xFFC9CED6);
  static const menuRing = Color(0xFFE8EBF0);
  static const ink1 = Color(0xFF12161F);
  static const ink2 = Color(0xFF4A5261);
  static const ink3 = Color(0xFF6B7380);

  // Accent (Dima blue). Note: white text on it is ~3.6:1 — fine for icons
  // and large/bold labels; body text on accent uses accentInk instead.
  static const accent = Color(0xFF4285F4);
  static const accentInk = Color(0xFF1A5FD0);
  static const accentSoft = Color(0xFFE8F0FE);
  static const danger = Color(0xFFA3221B);

  /// Secondary "wood" tone, used sparingly (drawer pending badge).
  static const wood = Color(0xFFB8956B);

  // Dark neutrals
  static const darkBackground = Color(0xFF0F141B);
  static const darkSurface = Color(0xFF161C25);
  static const darkSurfaceMuted = Color(0xFF1E2631);
  static const darkSurfaceSunken = Color(0xFF121820);
  static const darkLine = Color(0xFF2A3340);
  static const darkLineStrong = Color(0xFF3A4554);
  static const darkInk1 = Color(0xFFE8ECF2);
  static const darkInk2 = Color(0xFFB5BECB);
  static const darkInk3 = Color(0xFF97A1AF);
  static const darkAccent = Color(0xFF8AB0F7);
  static const darkAccentSoft = Color(0xFF1A2B4A);
}

/// Colors of the dashboard statistic cards and shortcut circles (Dima
/// reference). Kept here so feature UI never hard-codes colors.
abstract final class DeKpiColors {
  static const orange = Color(0xFFFF9800);
  static const green = Color(0xFF4CAF50);
  static const teal = Color(0xFF009688);
  static const indigo = Color(0xFF3F51B5);
  static const deepPurple = Color(0xFF673AB7);
  static const red = DePalette.danger;
  static const blue = DePalette.accent;

  // Shortcut circles
  static const shortcutGreen = Color(0xFF2E7D32);
  static const shortcutDeepOrange = Color(0xFFE65100);
  static const shortcutPurple = Color(0xFF8E24AA);
  static const shortcutOrange = Color(0xFFFB8C00);

  /// Soft grey shadow of the statistic cards.
  static const cardShadow = Color(0xFFE0E0E0);
  static const subtitle = Color(0xFF9E9E9E);
}

/// 4-pt spacing scale. Deliberately not scaled with ScreenUtil: tablets gain
/// room instead of enlarging everything.
abstract final class DeSpace {
  static const double xxs = 2;
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;

  static const double pagePhone = 16;
  static const double pageWide = 28;

  /// Comfortable reading width for forms and detail pages.
  static const double readableWidth = 760;
}

abstract final class DeRadius {
  static const double sm = 8;
  static const double control = 12;
  static const double card = 14;
  static const double dialog = 20;

  static const BorderRadius smAll = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius controlAll = BorderRadius.all(
    Radius.circular(control),
  );
  static const BorderRadius cardAll = BorderRadius.all(Radius.circular(card));
}

abstract final class DeMotion {
  static const fast = Duration(milliseconds: 120);
  static const normal = Duration(milliseconds: 240);
}

/// Minimum interactive size (Material accessibility guideline).
const double kDeMinTouchTarget = 48;
