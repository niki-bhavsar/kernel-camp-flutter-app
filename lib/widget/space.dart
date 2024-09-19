import 'package:flutter/material.dart';

class HorizontalSpace extends StatelessWidget {
  final double width;

  const HorizontalSpace({this.width = 32, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(width: width);
  }
}

class VerticalSpace extends StatelessWidget {
  final double height;

  const VerticalSpace({this.height = 24, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(height: height);
  }
}
