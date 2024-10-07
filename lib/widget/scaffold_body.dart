import 'package:flutter/material.dart';
import 'package:kernel_camp/theme/assets.dart';

class ScaffoldBody extends StatelessWidget {
  final Widget? child;

  const ScaffoldBody({this.child, super.key});

  @override
  Widget build(BuildContext context) {
    String backgroundImage = "";
    if (isDarkMode(context)) {
      backgroundImage = Assets.imgBackgroundDark;
    } else {
      backgroundImage = Assets.imgBackground;
    }
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset(
              backgroundImage,
              fit: BoxFit.cover,
            ),
          ),
          if (child != null) child!,
        ],
      ),
    );
  }

  bool isDarkMode(BuildContext context) => Theme.of(context).brightness == Brightness.dark;
}
