import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../status_colors.dart';
import '../tokens.dart';
import 'status.dart';

/// Inline message block (offline notice, info, warnings, errors).
class DeInfoBanner extends StatelessWidget {
  const DeInfoBanner({
    super.key,
    required this.message,
    this.title,
    this.icon = Icons.info_outline_rounded,
    this.tone = DeToneKind.info,
    this.action,
  });

  final String message;
  final String? title;
  final IconData icon;
  final DeToneKind tone;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final t = tone.resolve(context);
    final text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(DeSpace.md),
      decoration: BoxDecoration(
        color: t.background,
        borderRadius: DeRadius.controlAll,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: t.foreground),
          const SizedBox(width: DeSpace.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null)
                  Text(
                    title!,
                    style: text.labelLarge?.copyWith(color: t.foreground),
                  ),
                Text(
                  message,
                  style: text.bodySmall?.copyWith(color: t.foreground),
                ),
                if (action != null) ...[
                  const SizedBox(height: DeSpace.xs),
                  action!,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Empty state: explains why and proposes the next action.
class DeEmptyState extends StatelessWidget {
  const DeEmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scheme = Theme.of(context).colorScheme;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 420),
        child: Padding(
          padding: const EdgeInsets.all(DeSpace.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: context.status.line),
                ),
                child: Icon(icon, size: 30, color: scheme.onSurfaceVariant),
              ),
              const SizedBox(height: DeSpace.lg),
              Text(title, style: text.titleMedium, textAlign: TextAlign.center),
              const SizedBox(height: DeSpace.xs),
              Text(
                message,
                style: text.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
              if (action != null) ...[
                const SizedBox(height: DeSpace.lg),
                action!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class DeErrorView extends StatelessWidget {
  const DeErrorView({super.key, required this.error, this.onRetry});

  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return DeEmptyState(
      icon: Icons.cloud_off_rounded,
      title: 'common.error_title'.tr(),
      message: error.toString(),
      action: onRetry == null
          ? null
          : OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text('common.retry'.tr()),
            ),
    );
  }
}

/// Skeleton placeholder for lists while data loads.
class DeSkeletonList extends StatefulWidget {
  const DeSkeletonList({super.key, this.count = 5});

  final int count;

  @override
  State<DeSkeletonList> createState() => _DeSkeletonListState();
}

class _DeSkeletonListState extends State<DeSkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final muted = context.status.surfaceMuted;
    Widget bar(double width, double height) => Container(
          width: width,
          height: height,
          decoration: BoxDecoration(color: muted, borderRadius: DeRadius.smAll),
        );
    return Semantics(
      label: 'common.loading'.tr(),
      child: FadeTransition(
        opacity: Tween<double>(begin: 0.45, end: 1).animate(_controller),
        child: ListView.separated(
          padding: const EdgeInsets.all(DeSpace.lg),
          itemCount: widget.count,
          separatorBuilder: (_, __) => const SizedBox(height: DeSpace.sm),
          itemBuilder: (_, __) => Container(
            padding: const EdgeInsets.all(DeSpace.md + 2),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: DeRadius.cardAll,
              border: Border.all(color: context.status.line),
            ),
            child: Row(
              children: [
                bar(44, 44),
                const SizedBox(width: DeSpace.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      bar(180, 12),
                      const SizedBox(height: DeSpace.sm),
                      bar(120, 10),
                    ],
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

/// Maps an [AsyncValue] to data / skeleton / error. Previous data stays
/// visible while refreshing.
class DeAsyncBody<T> extends StatelessWidget {
  const DeAsyncBody({
    super.key,
    required this.value,
    required this.data,
    this.onRetry,
    this.loading,
  });

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback? onRetry;
  final Widget? loading;

  @override
  Widget build(BuildContext context) {
    return switch (value) {
      AsyncValue(:final value?, hasValue: true) => data(value as T),
      AsyncError(:final error) => DeErrorView(error: error, onRetry: onRetry),
      _ => loading ?? const DeSkeletonList(),
    };
  }
}
