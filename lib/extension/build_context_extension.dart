import 'package:flutter/material.dart';

extension BuidcontextExtension on BuildContext {
  showSnackBar(
    String message, {
    Duration? duration,
  }) {
    final snackBar = SnackBar(
      content: Text(message),
      behavior: SnackBarBehavior.fixed,
      duration: duration ?? const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(this)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }

  bool isSmallScreen() {
    return MediaQuery.of(this).size.width < 600;
  }
}
