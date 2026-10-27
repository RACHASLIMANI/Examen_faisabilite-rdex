import 'package:flutter/material.dart';

/// Raw palette. Only the theme builders read these constants; widgets must go
/// through `Theme.of(context).colorScheme` or [DeStatusColors] so that light
/// and dark themes stay consistent.
abstract final class DePalette {
  // Light neutrals
  static const background = Color(0xFFF4F6F9);
  static const surface = Color(0xFFFFFFFF);
  static const surfaceMuted = Color(0xFFEDF0F4);
  static const surfaceSunken = Color(0xFFF7F8FA);
  static const line = Color(0xFFE1E5EB);
  static const lineStrong = Color(0xFFC5CCD6);
  static const ink1 = Color(0xFF121721);
  static const ink2 = Color(0xFF465061);
  static const ink3 = Color(0xFF5F6877);

  // Accent — darker than a stock blue so white text keeps AA contrast.
  static const accent = Color(0xFF1F5FD1);
  static const accentInk = Color(0xFF174BA8);
  static const accentSoft = Color(0xFFE7EFFD);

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
