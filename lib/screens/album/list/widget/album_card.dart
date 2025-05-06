import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/album.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/image_view.dart';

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
    return SizedBox(
      height: 240,
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: Card(
                color: Theme.of(context).colorScheme.onInverseSurface,
                clipBehavior: Clip.hardEdge,
                margin: EdgeInsets.zero,
                child: InkWell(
                  onTap: onTap,
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width,
                    child: ProxyImageView(
                      imageUrl: album.coverImage,
                      defaultImage: Assets.appLogoRectangle,
                      width: double.infinity,
                      height: double.infinity,
                    ),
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
                  TextUtil.unescape(album.title ?? ""),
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
      ),
    );
  }
}
