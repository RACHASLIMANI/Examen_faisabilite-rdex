import 'package:flutter/material.dart';

import '../breakpoints.dart';
import '../status_colors.dart';
import '../tokens.dart';

class DeNavItem {
  const DeNavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.badgeCount = 0,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final int badgeCount;
}

/// Rounded floating bottom navigation bar, used on every screen size.
/// Sits in the Scaffold's bottom slot (never over the content) and respects
/// the system navigation inset.
class DeFloatingNavBar extends StatelessWidget {
  const DeFloatingNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
  });

  final List<DeNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final compact = context.isCompact;

    return SafeArea(
      top: false,
      minimum: EdgeInsets.fromLTRB(
        compact ? DeSpace.md : DeSpace.xxl,
        0,
        compact ? DeSpace.md : DeSpace.xxl,
        DeSpace.md,
      ),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: context.status.line),
              boxShadow: [
                BoxShadow(
                  color: scheme.shadow.withValues(alpha: 0.10),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(DeSpace.xs + 2),
              child: Row(
                children: [
                  for (var i = 0; i < items.length; i++)
                    Expanded(
                      child: _NavButton(
                        item: items[i],
                        selected: i == selectedIndex,
                        onTap: () => onSelected(i),
                        tall: !compact,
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

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.onTap,
    required this.tall,
  });

  final DeNavItem item;
  final bool selected;
  final VoidCallback onTap;
  final bool tall;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final color = selected ? scheme.primary : scheme.onSurfaceVariant;

    Widget icon = Icon(
      selected ? item.selectedIcon : item.icon,
      color: color,
      size: 24,
    );
    if (item.badgeCount > 0) {
      icon = Badge.count(count: item.badgeCount, child: icon);
    }

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: tall ? 64 : 58),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: DeSpace.xs),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                AnimatedContainer(
                  duration: DeMotion.normal,
                  curve: Curves.easeOutCubic,
                  padding: EdgeInsets.symmetric(
                    horizontal: selected ? DeSpace.lg + 2 : DeSpace.sm,
                    vertical: DeSpace.xs,
                  ),
                  decoration: BoxDecoration(
                    color:
                        selected ? scheme.primaryContainer : Colors.transparent,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: icon,
                ),
                const SizedBox(height: DeSpace.xxs + 1),
                Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: (tall ? text.labelMedium : text.labelSmall)?.copyWith(
                    color:
                        selected ? scheme.onSurface : scheme.onSurfaceVariant,
                    fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
