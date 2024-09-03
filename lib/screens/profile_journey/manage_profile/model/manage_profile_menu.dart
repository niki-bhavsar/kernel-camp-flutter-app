import 'package:flutter/material.dart';

class ManageProfileMenu {
  final String title;
  final ValueChanged<BuildContext> onTap;

  const ManageProfileMenu({
    required this.title,
    required this.onTap,
  });
}
