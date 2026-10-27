import 'package:flutter/material.dart';

import '../breakpoints.dart';
import '../tokens.dart';

class DeNavItem {
  const DeNavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    this.badgeCount = 0,
    this.emphasized = false,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final int badgeCount;

  /// Rendered as the filled accent circle in the middle of the bar.
  final bool emphasized;
}

/// Bottom navigation bar after the Dima_app reference: white bar attached to
/// the bottom with rounded top corners, thin (linear) icons that turn bold and
/// accent when selected, always-visible labels, and one emphasized item drawn
/// as a filled accent circle. Same bar on phones and tablets (larger metrics).
///
/// [selectedIndex] may be -1 when the current page is not an item (the
/// emphasized item can be an action rather than a destination).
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
    final tablet = !context.isCompact;
    final circle = tablet ? 58.0 : 52.0;
    final scheme = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: scheme.shadow.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: tablet ? 40 : DeSpace.sm,
            vertical: DeSpace.sm,
          ),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: tablet ? 76 : 68),
            child: Row(
              children: [
                for (var i = 0; i < items.length; i++)
                  Expanded(
                    child: _NavButton(
                      item: items[i],
                      selected: i == selectedIndex,
                      circle: circle,
                      tablet: tablet,
                      onTap: () => onSelected(i),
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

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.item,
    required this.selected,
    required this.circle,
    required this.tablet,
    required this.onTap,
  });

  final DeNavItem item;
  final bool selected;
  final double circle;
  final bool tablet;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final accent = scheme.primary;

    Widget icon;
    if (item.emphasized) {
      icon = AnimatedContainer(
        duration: DeMotion.normal,
        width: circle,
        height: circle - 6,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: accent,
          boxShadow: [
            BoxShadow(
              color: accent.withValues(alpha: selected ? 0.4 : 0.25),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Icon(item.selectedIcon, size: 24, color: scheme.onPrimary),
      );
    } else {
      Widget glyph = Icon(
        selected ? item.selectedIcon : item.icon,
        size: 24,
        color: selected ? accent : scheme.onSurface,
      );
      if (item.badgeCount > 0) {
        glyph = Badge.count(count: item.badgeCount, child: glyph);
      }
      icon = SizedBox(height: circle - 6, child: Center(child: glyph));
    }

    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: onTap,
        radius: circle * 0.7,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            icon,
            const SizedBox(height: DeSpace.xxs),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: tablet ? 12 : 11,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? accent : DePalette.ink3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
