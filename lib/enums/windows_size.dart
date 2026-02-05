enum WindowSize {
  /// Width < 600dp - Most phones in portrait
  compact,

  /// Width 600dp - 839dp - Tablets in portrait, large phones in landscape
  medium,

  /// Width ≥ 840dp - Tablets in landscape, desktops
  expanded
  ;

  /// Material Design 3 breakpoint: compact to medium transition
  static const double compactMaxWidth = 600;

  /// Material Design 3 breakpoint: medium to expanded transition
  static const double mediumMaxWidth = 840;

  /// Creates a [WindowSize] from the given [width] in logical pixels.
  static WindowSize fromWidth(double width) {
    if (width < compactMaxWidth) return WindowSize.compact;
    if (width < mediumMaxWidth) return WindowSize.medium;
    return WindowSize.expanded;
  }
}
