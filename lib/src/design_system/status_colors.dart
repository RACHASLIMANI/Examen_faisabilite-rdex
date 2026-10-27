import 'package:flutter/material.dart';

/// A background / foreground pair used by pills, banners and icon tiles.
@immutable
class DeTone {
  const DeTone({required this.background, required this.foreground});

  final Color background;
  final Color foreground;

  static DeTone lerp(DeTone a, DeTone b, double t) => DeTone(
        background: Color.lerp(a.background, b.background, t)!,
        foreground: Color.lerp(a.foreground, b.foreground, t)!,
      );
}

/// Semantic status colours that Material's [ColorScheme] does not provide.
@immutable
class DeStatusColors extends ThemeExtension<DeStatusColors> {
  const DeStatusColors({
    required this.neutral,
    required this.info,
    required this.success,
    required this.warning,
    required this.danger,
    required this.line,
    required this.lineStrong,
    required this.surfaceMuted,
    required this.surfaceSunken,
  });

  final DeTone neutral;
  final DeTone info;
  final DeTone success;
  final DeTone warning;
  final DeTone danger;
  final Color line;
  final Color lineStrong;
  final Color surfaceMuted;
  final Color surfaceSunken;

  static const light = DeStatusColors(
    neutral:
        DeTone(background: Color(0xFFEDF0F4), foreground: Color(0xFF121721)),
    info: DeTone(background: Color(0xFFE7EFFD), foreground: Color(0xFF174BA8)),
    success: DeTone(
      background: Color(0xFFE6F2EA),
      foreground: Color(0xFF1E5E3A),
    ),
    warning: DeTone(
      background: Color(0xFFFFF3DC),
      foreground: Color(0xFF6E4400),
    ),
    danger:
        DeTone(background: Color(0xFFFDECEA), foreground: Color(0xFF912018)),
    line: Color(0xFFE1E5EB),
    lineStrong: Color(0xFFC5CCD6),
    surfaceMuted: Color(0xFFEDF0F4),
    surfaceSunken: Color(0xFFF7F8FA),
  );

  static const dark = DeStatusColors(
    neutral:
        DeTone(background: Color(0xFF1E2631), foreground: Color(0xFFE8ECF2)),
    info: DeTone(background: Color(0xFF1A2B4A), foreground: Color(0xFFAFC8FA)),
    success: DeTone(
      background: Color(0xFF15301F),
      foreground: Color(0xFF9FD8B3),
    ),
    warning: DeTone(
      background: Color(0xFF3A2A0C),
      foreground: Color(0xFFF5C979),
    ),
    danger:
        DeTone(background: Color(0xFF3D1714), foreground: Color(0xFFF4A8A0)),
    line: Color(0xFF2A3340),
    lineStrong: Color(0xFF3A4554),
    surfaceMuted: Color(0xFF1E2631),
    surfaceSunken: Color(0xFF121820),
  );

  @override
  DeStatusColors copyWith({
    DeTone? neutral,
    DeTone? info,
    DeTone? success,
    DeTone? warning,
    DeTone? danger,
    Color? line,
    Color? lineStrong,
    Color? surfaceMuted,
    Color? surfaceSunken,
  }) {
    return DeStatusColors(
      neutral: neutral ?? this.neutral,
      info: info ?? this.info,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
      line: line ?? this.line,
      lineStrong: lineStrong ?? this.lineStrong,
      surfaceMuted: surfaceMuted ?? this.surfaceMuted,
      surfaceSunken: surfaceSunken ?? this.surfaceSunken,
    );
  }

  @override
  DeStatusColors lerp(ThemeExtension<DeStatusColors>? other, double t) {
    if (other is! DeStatusColors) return this;
    return DeStatusColors(
      neutral: DeTone.lerp(neutral, other.neutral, t),
      info: DeTone.lerp(info, other.info, t),
      success: DeTone.lerp(success, other.success, t),
      warning: DeTone.lerp(warning, other.warning, t),
      danger: DeTone.lerp(danger, other.danger, t),
      line: Color.lerp(line, other.line, t)!,
      lineStrong: Color.lerp(lineStrong, other.lineStrong, t)!,
      surfaceMuted: Color.lerp(surfaceMuted, other.surfaceMuted, t)!,
      surfaceSunken: Color.lerp(surfaceSunken, other.surfaceSunken, t)!,
    );
  }
}

extension DeThemeContext on BuildContext {
  DeStatusColors get status =>
      Theme.of(this).extension<DeStatusColors>() ?? DeStatusColors.light;
}
