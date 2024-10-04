import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../data/entity/model/album.dart';
import '../../../../theme/assets.dart';
import '../../../../util/intl_util.dart';

class AlbumCard extends StatelessWidget {
  final Album album;
  final VoidCallback? onTap;

  const AlbumCard({
    super.key,
    required this.album,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Card(
              elevation: 0,
              color: Theme.of(context).colorScheme.onInverseSurface,
              clipBehavior: Clip.hardEdge,
              margin: EdgeInsets.zero,
              child: InkWell(
                onTap: onTap,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: album.coverImage == null
                      ? _defaultImage
                      : _albumCoverImage(album.coverImage ?? ""),
                ),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                album.title ?? "",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                IntlUtil.formatBirthDate(album.startDate) ?? "", //"March 6",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _albumCoverImage(String imageUrl) => CachedNetworkImage(
        imageUrl: imageUrl,
        errorWidget: (context, url, error) {
          return _defaultImage;
        },
        placeholder: (c, u) => _defaultImage,
        fit: BoxFit.cover,
      );

  Widget get _defaultImage => Padding(
        padding: const EdgeInsets.all(24.0),
        child: SvgPicture.asset(
          Assets.appLogoRectangle,
        ),
      );
}
