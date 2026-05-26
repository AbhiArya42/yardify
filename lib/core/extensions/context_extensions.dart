import 'package:flutter/material.dart';

extension ContextExtensions on BuildContext {
  // MediaQuery shorthands
  double get screenHeight => MediaQuery.sizeOf(this).height;
  double get screenWidth => MediaQuery.sizeOf(this).width;

  // Theme shorthands
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // Navigation shorthands
  void pop<T>([T? result]) => Navigator.of(this).pop(result);
}
