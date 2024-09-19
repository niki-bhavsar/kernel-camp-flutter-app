import 'package:flutter/material.dart';
import 'package:kernel_camp/theme/assets.dart';

class ScaffoldBody extends StatelessWidget {
  final Widget? child;

  const ScaffoldBody({this.child, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Image.asset(
              Assets.imgBackground,
              fit: BoxFit.cover,
            ),
          ),
          if (child != null) child!,
        ],
      ),
    );
  }
}
