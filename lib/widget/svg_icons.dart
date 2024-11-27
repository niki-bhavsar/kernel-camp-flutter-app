import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

enum SvgIcons {
  appLogoSquare("ic_app_logo_square"),
  appLogoRectangle("ic_app_logo_rectangle"),
  albums("ic_albums"),
  albumsFilled("ic_albums_filled"),
  home("ic_home"),
  homeFilled("ic_home_filled"),
  person("ic_person"),
  personFilled("ic_person_filled"),
  settings("ic_settings"),
  settingsFilled("ic_settings_filled"),
  monitoring("ic_monitoring"),
  bookmark("ic_bookmark");

  final String slug;

  const SvgIcons(this.slug);

  String get assetPath => "assets/images/$slug.svg";
}

class SvgIcon extends StatelessWidget {
  const SvgIcon(
    this.data, {
    super.key,
    this.color,
    this.size,
  });

  final Color? color;
  final double? size;
  final SvgIcons data;

  @override
  Widget build(BuildContext context) {
    final theme = IconTheme.of(context);
    return SvgPicture.asset(
      data.assetPath,
      colorFilter: ColorFilter.mode(color ?? theme.color!, BlendMode.srcIn),
      height: size ?? theme.size,
      width: size ?? theme.size,
      fit: BoxFit.contain,
    );
  }
}
