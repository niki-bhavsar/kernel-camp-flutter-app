import 'package:any_link_preview/any_link_preview.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/article.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

import 'article_image_preview.dart';

class LinkPreview extends StatelessWidget {
  final Article article;

  const LinkPreview({
    super.key,
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    return AnyLinkPreview.builder(
      link: article.link,
      errorWidget: Card(
        color: Colors.grey[300],
        child: GestureDetector(
          onTap: () {
            UrlLauncherUtil.openUrl(article.link);
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
            child: Center(
              child: Text(
                article.link,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: Theme.of(context).colorScheme.primary),
              ),
            ),
          ),
        ),
      ),
      itemBuilder: (context, metadata, imageProvider, _) {
        return Card(
          color: Theme.of(context).colorScheme.onInverseSurface,
          clipBehavior: Clip.hardEdge,
          child: InkWell(
            onTap: () {
              UrlLauncherUtil.openUrl(article.link);
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ArticleImagePreview(imageProvider: imageProvider),
                Container(
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (metadata.title != null)
                        Text(
                          metadata.title!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(fontWeight: FontWeight.w600),
                        ),
                      if (metadata.title != null) const SizedBox(height: 4),
                      if (metadata.desc != null)
                        Text(
                          metadata.desc!,
                          maxLines: 2,
                          style: Theme.of(context).textTheme.labelMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
