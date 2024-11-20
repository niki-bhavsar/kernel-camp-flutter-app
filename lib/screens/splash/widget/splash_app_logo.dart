import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/theme/assets.dart';

class SplashAppLogo extends StatelessWidget {
  const SplashAppLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 512),
        padding: const EdgeInsets.all(96.0),
        child: SvgPicture.asset(
          Assets.appLogoSquare,
          fit: BoxFit.fitWidth,
        ),
      ),
    );
  }
}
