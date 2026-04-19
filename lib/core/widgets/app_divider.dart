import 'package:flutter/material.dart';

class AppDivider extends StatelessWidget {
  final double thickness;
  final double verticalMargin;

  const AppDivider({
    super.key,
    this.thickness = 1,
    this.verticalMargin = 0,
  });

  @override
  Widget build(BuildContext context) {

    final theme = Theme.of(context);
    final isLight = theme.brightness == Brightness.light;

    return Container(
      margin: EdgeInsets.symmetric(vertical: verticalMargin),
      child: Divider(
        thickness: thickness,
        color: isLight
            ? Colors.black.withValues(alpha: 0.08)
            : Colors.white.withValues(alpha: 0.08),
      ),
    );
  }
}