import 'package:flutter/material.dart';

class ResponsiveDataColumn extends StatelessWidget {
  final Widget child;

  const ResponsiveDataColumn({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constrains) {
        if (constrains.maxWidth >= 600) {
          return Flexible(
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: FittedBox(
                  child: child,
                ),
              ),
            ),
          );
        } else {
          return InteractiveViewer(
            panEnabled: false,
            // Set it to false to prevent panning.
            boundaryMargin: EdgeInsets.all(80),
            minScale: 0.5,
            maxScale: 4,
            child: Column(
              children: [
                FittedBox(
                  child: child,
                ),
              ],
            ),
          );
        }
      },
    );
  }
}
