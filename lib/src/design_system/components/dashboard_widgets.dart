import 'package:flutter/material.dart';

import '../tokens.dart';

/// Drawer menu button after the Dima reference: grey ring → white disc →
/// list icon. Opens the nearest Scaffold drawer.
class DeMenuToggle extends StatelessWidget {
  const DeMenuToggle({super.key, required this.tooltip, required this.onTap});

  static const double size = 53;

  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        customBorder: const CircleBorder(),
        splashColor: scheme.primary.withValues(alpha: 0.12),
        highlightColor: scheme.primary.withValues(alpha: 0.06),
        onTap: onTap,
        child: Tooltip(
          message: tooltip,
          child: Ink(
            width: size,
            height: size,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: DePalette.menuRing,
            ),
            child: Padding(
              padding: const EdgeInsets.all(3),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: scheme.surface,
                ),
                child: Center(
                  child: Icon(
                    Icons.format_list_bulleted_rounded,
                    size: 26,
                    color: scheme.onSurface,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DeShortcut {
  const DeShortcut({
    required this.label,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
}

/// Row of tinted round shortcuts with a label underneath (Dima reference).
class DeShortcutCircles extends StatelessWidget {
  const DeShortcutCircles({super.key, required this.items});

  final List<DeShortcut> items;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final item in items)
          Expanded(
            child: Semantics(
              button: true,
              label: item.label,
              excludeSemantics: true,
              child: InkResponse(
                onTap: item.onTap,
                radius: 40,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: item.color.withValues(alpha: 0.14),
                      ),
                      child: Icon(item.icon, color: item.color, size: 24),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.onSurface,
                          ),
                    ),
                  ],
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class DeStat {
  const DeStat({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    this.onTap,
  });

  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final VoidCallback? onTap;
}

/// Grid of square statistic cards (Dima reference): white, radius 24, soft
/// grey shadow, title, large colored value, grey subtitle. 2–3 columns.
class DeStatGrid extends StatelessWidget {
  const DeStatGrid({super.key, required this.stats});

  final List<DeStat> stats;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Same grid as the Dima reference: 2 columns on phones, 3 on tablets.
        final columns = (constraints.maxWidth / 170).floor().clamp(2, 3);
        final large = columns > 2;
        final gap = large ? 20.0 : 12.0;
        // Square on phones like the reference; slightly wider than tall on
        // tablets (a ~350 dp square would be mostly empty). Taller when the
        // user enlarges text, so labels and values never overflow.
        final textScale =
            (MediaQuery.textScalerOf(context).scale(15) / 15).clamp(1.0, 1.6);
        final baseRatio = large ? 1.45 : 1.0;
        return GridView(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: gap,
            mainAxisSpacing: gap,
            childAspectRatio: baseRatio / textScale,
          ),
          children: [
            for (final s in stats) _StatCard(stat: s, large: large),
          ],
        );
      },
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.stat, required this.large});

  final DeStat stat;

  /// Tablet metrics: bigger padding, title and value.
  final bool large;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Semantics(
      button: stat.onTap != null,
      label: '${stat.title}: ${stat.value}, ${stat.subtitle}',
      excludeSemantics: true,
      // Shadow on an outer white box; the Material inside only clips the
      // ripple (a shadow-only Ink decoration would tint the whole card grey).
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(24),
          boxShadow: const [
            BoxShadow(
              color: DeKpiColors.cardShadow,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Material(
          type: MaterialType.transparency,
          borderRadius: BorderRadius.circular(24),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: stat.onTap,
            child: Padding(
              padding: EdgeInsets.all(large ? 24 : 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    stat.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: scheme.onSurface,
                      fontSize: large ? 17 : 15,
                    ),
                  ),
                  const Spacer(),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      stat.value,
                      style: TextStyle(
                        fontSize: large ? 48 : 36,
                        fontWeight: FontWeight.bold,
                        color: stat.color,
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                  ),
                  Text(
                    stat.subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: DeKpiColors.subtitle,
                      fontSize: large ? 14 : 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
