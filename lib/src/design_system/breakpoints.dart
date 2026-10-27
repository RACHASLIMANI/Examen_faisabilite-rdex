import 'package:flutter/widgets.dart';

enum DeWindowSize { compact, medium, expanded }

/// Single source of truth for responsive decisions.
abstract final class DeBreakpoints {
  static const double medium = 600;
  static const double expanded = 1024;

  static DeWindowSize of(double width) {
    if (width >= expanded) return DeWindowSize.expanded;
    if (width >= medium) return DeWindowSize.medium;
    return DeWindowSize.compact;
  }
}

extension DeWindowSizeContext on BuildContext {
  DeWindowSize get windowSize =>
      DeBreakpoints.of(MediaQuery.sizeOf(this).width);

  bool get isCompact => windowSize == DeWindowSize.compact;
  bool get isExpanded => windowSize == DeWindowSize.expanded;
}
