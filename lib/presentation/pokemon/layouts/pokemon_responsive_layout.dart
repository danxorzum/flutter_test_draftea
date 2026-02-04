import 'package:flutter/material.dart';

/// Material Design 3 Window Size Classes.
///
/// These breakpoints follow the official Material Design 3 guidelines
/// for adaptive layouts.
///
/// Reference: https://m3.material.io/foundations/layout/applying-layout/window-size-classes
///
/// | Class    | Width        | Typical devices                              |
/// |----------|--------------|----------------------------------------------|
/// | Compact  | < 600dp      | Phones in portrait                           |
/// | Medium   | 600 - 839dp  | Tablets portrait, large phones landscape     |
/// | Expanded | >= 840dp     | Tablets landscape, desktops                  |
enum WindowSizeClass {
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

  /// Creates a [WindowSizeClass] from the given [width] in logical pixels.
  static WindowSizeClass fromWidth(double width) {
    if (width < compactMaxWidth) return WindowSizeClass.compact;
    if (width < mediumMaxWidth) return WindowSizeClass.medium;
    return WindowSizeClass.expanded;
  }
}

/// {@template pokemon_responsive_layout}
/// A responsive layout that adapts between mobile (single panel) and
/// desktop (master-detail) views.
///
/// On mobile: Shows [secondaryChild] if provided, otherwise [child].
/// On tablet/desktop: Shows both panels side by side.
/// {@endtemplate}
class PokemonResponsiveLayout extends StatelessWidget {
  /// {@macro pokemon_responsive_layout}
  const PokemonResponsiveLayout({
    required this.child,
    required this.title,
    this.secondaryChild,
    super.key,
  });

  /// Title displayed in the AppBar (mobile/tablet).
  final String title;

  /// Primary content (e.g., list view). Always visible on desktop.
  final Widget child;

  /// Secondary content (e.g., detail view). Optional.
  /// On mobile: If provided, replaces primaryChild.
  /// On desktop: Shown alongside primaryChild.
  final Widget? secondaryChild;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = WindowSizeClass.fromWidth(constraints.maxWidth);

        return switch (sizeClass) {
          WindowSizeClass.compact => _MobileLayout(
            title: title,
            child: secondaryChild ?? child,
          ),
          WindowSizeClass.medium => _TabletLayout(
            title: title,
            primaryChild: child,
            secondaryChild: secondaryChild,
          ),
          WindowSizeClass.expanded => _DesktopLayout(
            primaryChild: child,
            secondaryChild: secondaryChild,
          ),
        };
      },
    );
  }
}

class _MobileLayout extends StatelessWidget {
  const _MobileLayout({required this.child, required this.title});

  final Widget child;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(child: child),
    );
  }
}

class _TabletLayout extends StatelessWidget {
  const _TabletLayout({
    required this.title,
    required this.primaryChild,
    this.secondaryChild,
  });

  final String title;
  final Widget primaryChild;
  final Widget? secondaryChild;

  @override
  Widget build(BuildContext context) {
    final hasSecondary = secondaryChild != null;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: hasSecondary ? 1 : 2,
              child: primaryChild,
            ),
            if (hasSecondary) ...[
              const VerticalDivider(width: 1),
              Expanded(child: secondaryChild!),
            ],
          ],
        ),
      ),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout({
    required this.primaryChild,
    this.secondaryChild,
  });

  final Widget primaryChild;
  final Widget? secondaryChild;

  @override
  Widget build(BuildContext context) {
    final hasSecondary = secondaryChild != null;

    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            Expanded(
              flex: hasSecondary ? 1 : 2,
              child: primaryChild,
            ),
            if (hasSecondary) ...[
              const VerticalDivider(width: 1),
              Expanded(flex: 2, child: secondaryChild!),
            ],
          ],
        ),
      ),
    );
  }
}
