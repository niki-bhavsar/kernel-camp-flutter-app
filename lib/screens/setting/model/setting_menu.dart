import 'package:flutter/material.dart';

class SettingMenu {
  final String title;
  final String? icon;
  final ValueChanged<BuildContext> onTap;

  const SettingMenu({
    required this.title,
    this.icon,
    required this.onTap,
  });
}
