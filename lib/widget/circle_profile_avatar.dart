import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/theme/assets.dart';

class CircleProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final double width;
  final double height;
  final VoidCallback? onTap;

  const CircleProfileAvatar({
    super.key,
    this.width = 32,
    this.height = 32,
    this.imageUrl,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        elevation: 0,
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey[200]!, width: width/24),
          borderRadius: BorderRadius.circular(width / 2),
        ),
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
            width: width,
            height: height,
            child: imageUrl == null ? _defaultImage : _profileLogo(),
            ),
      ),
    );
  }

  Widget _profileLogo() => CachedNetworkImage(
        imageUrl: imageUrl ?? "",
        errorWidget: (context, url, error) {
          return _defaultImage;
        },
        placeholder: (c, u) => _defaultImage,
        fit: BoxFit.cover,
      );

  Widget get _defaultImage => Padding(
        padding: const EdgeInsets.all(12.0),
        child: SvgPicture.asset(
          Assets.icPerson,
        ),
      );
}
