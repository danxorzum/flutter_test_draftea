import 'package:dynamic_color/dynamic_color.dart';
import 'package:flutter/material.dart';

extension ContextX on BuildContext {
  Color getHarmonizedColor(Color rawTypeColor) {
    final colorScheme = Theme.of(this).colorScheme;
    return rawTypeColor.harmonizeWith(colorScheme.primary);
  }

  ColorScheme get colorScheme => Theme.of(this).colorScheme;
  Color get primaryColor => colorScheme.primary;
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => theme.textTheme;
}
