import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class DownloadCard extends StatelessWidget {
  final String downloadIcon;
  final VoidCallback? onTap;

  const DownloadCard({
    super.key,
    required this.downloadIcon,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: SizedBox(
        width: 240,
        child: SvgPicture.asset(
          downloadIcon,
          height: 76,
        ),
      ),
    );
  }
}
