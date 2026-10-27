import 'package:flutter/material.dart';

import '../de_theme.dart';
import '../status_colors.dart';
import '../tokens.dart';

enum DeToneKind { neutral, info, success, warning, danger, ink }

extension DeToneResolve on DeToneKind {
  DeTone resolve(BuildContext context) {
    final status = context.status;
    final scheme = Theme.of(context).colorScheme;
    return switch (this) {
      DeToneKind.neutral => status.neutral,
      DeToneKind.info => status.info,
      DeToneKind.success => status.success,
      DeToneKind.warning => status.warning,
      DeToneKind.danger => status.danger,
      DeToneKind.ink => DeTone(
          background: scheme.secondary,
          foreground: scheme.onSecondary,
        ),
    };
  }
}

/// Status label: always text (+ optional icon), never colour alone.
class DeStatusPill extends StatelessWidget {
  const DeStatusPill({
    super.key,
    required this.label,
    this.tone = DeToneKind.neutral,
    this.icon,
  });

  final String label;
  final DeToneKind tone;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final t = tone.resolve(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 26),
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: 10,
        vertical: 3,
      ),
      decoration: ShapeDecoration(
        color: t.background,
        shape: const StadiumBorder(),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: t.foreground),
            const SizedBox(width: DeSpace.xs),
          ],
          Flexible(
            child: Text(
              label,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: t.foreground,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Square tinted tile holding an icon (list leading, KPI, hero cards).
class DeIconTile extends StatelessWidget {
  const DeIconTile({
    super.key,
    required this.icon,
    this.tone = DeToneKind.info,
    this.size = 44,
  });

  final IconData icon;
  final DeToneKind tone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = tone.resolve(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: t.background,
        borderRadius: DeRadius.controlAll,
      ),
      child: Icon(icon, color: t.foreground, size: size * 0.5),
    );
  }
}

/// Circular avatar with initials.
class DeInitialsAvatar extends StatelessWidget {
  const DeInitialsAvatar({
    super.key,
    required this.name,
    this.size = 40,
    this.brand = false,
  });

  final String name;
  final double size;

  /// Filled accent background with white initials (drawer header).
  final bool brand;

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+')).where((p) => p.isNotEmpty);
    return parts.take(2).map((p) => p[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: brand ? scheme.primary : scheme.primaryContainer,
        shape: BoxShape.circle,
      ),
      child: Text(
        _initials,
        style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: brand ? scheme.onPrimary : scheme.onPrimaryContainer,
              fontSize: size * (brand ? 0.34 : 0.36),
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

/// Visible marker for demonstration data and non-official test content.
class DeDemoTag extends StatelessWidget {
  const DeDemoTag(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final t = context.status.warning;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: t.background,
        borderRadius: DeRadius.smAll,
        border: Border.all(color: t.foreground.withValues(alpha: 0.35)),
      ),
      child: Text(
        label,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: deMono(context, size: 11, color: t.foreground),
      ),
    );
  }
}
