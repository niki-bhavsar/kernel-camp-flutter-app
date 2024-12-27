import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DownloadCard extends StatelessWidget {
  final String downloadIcon;
  final VoidCallback? onTap;
  final double height;

  const DownloadCard({
    super.key,
    required this.downloadIcon,
    this.onTap,
    this.height = 76,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SvgPicture.asset(
        downloadIcon,
        height: height,
      ),
    );
  }
}
