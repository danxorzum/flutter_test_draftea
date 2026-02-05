import 'package:flutter/material.dart';
import 'package:pokemon_test/enums/enums.dart';
import 'package:pokemon_test/presentation/pokemon/layouts/widgets/pokemon_desktop_app_bar.dart';

/// {@template pokemon_responsive_layout}
/// A responsive layout for pokemon views.
/// {@endtemplate}
class PokemonResponsiveLayout extends StatelessWidget {
  /// {@macro pokemon_responsive_layout}
  const PokemonResponsiveLayout({
    required this.compactChild,
    required this.title,
    required this.expandedChild,
    super.key,
  });

  /// Title displayed in the View
  final String title;

  /// mobile child
  final Widget compactChild;

  /// desktop child
  final Widget expandedChild;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final sizeClass = WindowSize.fromWidth(constraints.maxWidth);

        return SizedBox.expand(
          child: switch (sizeClass) {
            WindowSize.compact => _MobileLayout(
              title: title,
              child: compactChild,
            ),
            _ => _DesktopLayout(
              title: title,
              child: expandedChild,
            ),
          },
        );
      },
    );
  }
}

class _MobileLayout extends StatelessWidget {
  const _MobileLayout({
    required this.title,
    required this.child,
  });

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PokemonMobileAppBar(title: title),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.only(top: 20, left: 20, right: 20),
          child: SizedBox.expand(child: child),
        ),
      ),
    );
  }
}

class _DesktopLayout extends StatelessWidget {
  const _DesktopLayout({
    required this.child,
    required this.title,
  });

  final Widget child;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PokemonDesktopAppBar(title: title),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.only(top: 20),
              child: SizedBox.expand(child: child),
            ),
          ),
        ),
      ),
    );
  }
}
