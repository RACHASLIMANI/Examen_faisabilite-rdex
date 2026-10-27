import 'package:flutter/material.dart';

import '../breakpoints.dart';
import '../de_theme.dart';
import '../status_colors.dart';
import '../tokens.dart';

/// Flat card with a hairline border and a ripple clipped to its shape.
class DeCard extends StatelessWidget {
  const DeCard({
    super.key,
    required this.child,
    this.onTap,
    this.padding = const EdgeInsets.all(DeSpace.lg),
    this.color,
  });

  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry padding;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Material(
      color: color ?? scheme.surface,
      shape: RoundedRectangleBorder(
        borderRadius: DeRadius.cardAll,
        side: BorderSide(color: context.status.line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

/// Uppercase section label, optionally with a trailing action.
class DeOverline extends StatelessWidget {
  const DeOverline(this.text, {super.key, this.trailing});

  final String text;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
          letterSpacing: 0.9,
        );
    return Padding(
      padding: const EdgeInsetsDirectional.only(bottom: DeSpace.sm),
      child: Row(
        children: [
          Expanded(child: Text(text.toUpperCase(), style: style)),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

/// Label / value line used in detail cards. [mono] is for identifiers.
class DeKeyValue extends StatelessWidget {
  const DeKeyValue({
    super.key,
    required this.label,
    required this.value,
    this.mono = false,
  });

  final String label;
  final String value;
  final bool mono;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: DeSpace.xs + 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(flex: 2, child: Text(label, style: text.bodySmall)),
          const SizedBox(width: DeSpace.md),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: mono
                  ? deMono(context, size: 13, color: text.bodyMedium?.color)
                  : text.bodyMedium?.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}

/// Scrollable page body centred at a readable width, with responsive padding.
class DePageBody extends StatelessWidget {
  const DePageBody({
    super.key,
    required this.children,
    this.maxWidth = DeSpace.readableWidth,
    this.bottomPadding = DeSpace.xxxl,
  });

  final List<Widget> children;
  final double maxWidth;
  final double bottomPadding;

  @override
  Widget build(BuildContext context) {
    final pad = context.isCompact ? DeSpace.pagePhone : DeSpace.pageWide;
    return ListView(
      padding: EdgeInsetsDirectional.fromSTEB(pad, pad, pad, bottomPadding),
      children: [
        for (final child in children)
          Center(
            child: ConstrainedBox(
              constraints: BoxConstraints(maxWidth: maxWidth),
              // Full readable width so text stays start-aligned.
              child: SizedBox(width: double.infinity, child: child),
            ),
          ),
      ],
    );
  }
}

/// Sticky bottom action area (forms, detail screens).
class DeBottomActionBar extends StatelessWidget {
  const DeBottomActionBar({super.key, required this.children, this.caption});

  final List<Widget> children;
  final String? caption;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: scheme.surface,
        border: Border(top: BorderSide(color: context.status.line)),
      ),
      child: SafeArea(
        top: false,
        // heightFactor 1: shrink-wrap vertically (a plain Center would fill
        // the Scaffold's bottom slot and squeeze the body to zero height).
        child: Center(
          heightFactor: 1,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: DeSpace.readableWidth),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                DeSpace.lg,
                DeSpace.md,
                DeSpace.lg,
                DeSpace.md,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (caption != null)
                    Padding(
                      padding: const EdgeInsets.only(bottom: DeSpace.sm),
                      child: Text(
                        caption!,
                        style: Theme.of(context).textTheme.labelSmall,
                        textAlign: TextAlign.center,
                      ),
                    ),
                  Row(
                    children: [
                      for (var i = 0; i < children.length; i++) ...[
                        if (i > 0) const SizedBox(width: DeSpace.md),
                        children[i],
                      ],
                    ],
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

/// Grid whose column count follows the available width.
class DeResponsiveGrid extends StatelessWidget {
  const DeResponsiveGrid({
    super.key,
    required this.children,
    this.minItemWidth = 160,
    this.spacing = DeSpace.md,
  });

  final List<Widget> children;
  final double minItemWidth;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = (constraints.maxWidth / minItemWidth).floor().clamp(
              1,
              6,
            );
        final itemWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final child in children)
              SizedBox(width: itemWidth, child: child),
          ],
        );
      },
    );
  }
}
