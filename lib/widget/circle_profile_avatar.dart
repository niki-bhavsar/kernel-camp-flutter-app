import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_network/image_network.dart';
import 'package:kernel_camp/theme/assets.dart';

class CircleProfileAvatar extends StatelessWidget {
  final String? imageUrl;
  final double size;
  final VoidCallback? onTap;
  final String? placeholderAsset;

  const CircleProfileAvatar({
    super.key,
    this.size = 32,
    this.imageUrl,
    this.placeholderAsset,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.grey[200]!, width: size / 24),
          borderRadius: BorderRadius.circular(size / 2),
        ),
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: size,
          height: size,
          child: Builder(
            builder: (context) {
              if (kIsWeb) {
                return _profileLogo2(context);
              } else {
                return _profileLogo();
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _profileLogo2(BuildContext context) {
    return ImageNetwork(
      image: imageUrl ?? "",
      height: size,
      width: size,
      curve: Curves.easeIn,
      fitAndroidIos: BoxFit.cover,
      fitWeb: BoxFitWeb.cover,
      onLoading: CircularProgressIndicator(
        color: Theme.of(context).colorScheme.primary,
      ),
      onError: _defaultImage,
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
          placeholderAsset ?? Assets.icPerson,
        ),
      );
}
