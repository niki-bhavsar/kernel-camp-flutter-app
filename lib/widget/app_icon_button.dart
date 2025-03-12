import 'package:flutter/material.dart';

class AppIconButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final Color? color;
  final String? semanticLabel;
  final IconData? icon;
  final Widget? child;

  const AppIconButton(
      {super.key, this.icon, required this.onPressed, this.color, this.semanticLabel, this.child});

  @override
  Widget build(BuildContext context) {
    Color? newColor = color;
    newColor ??= Theme.of(context).colorScheme.primary;
    return IconButton(
      padding: EdgeInsets.zero,
      visualDensity: VisualDensity.compact,
      icon: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: newColor.withAlpha(50),
        ),
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(12),
        child: child ??
            Icon(
              icon,
              size: 20,
              color: newColor,
              semanticLabel: semanticLabel,
            ),
      ),
      onPressed: onPressed,
    );
  }
}
