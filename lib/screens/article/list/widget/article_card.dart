import 'package:any_link_preview/any_link_preview.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/article.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/app_dialog.dart';

import '../article_bloc.dart';
import 'article_image_preview.dart';

class ArticleCard extends StatelessWidget {
  final Article article;
  final double maxHeight;

  const ArticleCard({
    super.key,
    required this.article,
    this.maxHeight = 140,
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
            onLongPress: () {
              final isAdmin = GetIt.instance.get<SessionPref>().isManager();
              if (isAdmin) {
                AppDialog(
                  title: 'Delete Article?',
                  message: 'Are you sure you want to delete this article?',
                  positiveText: 'action_ok'.tr(),
                  negativeText: 'action_cancel'.tr(),
                  onPositiveClick: () {
                    AnalyticsEvent.articleDelete.logEvent();
                    article.isApproved = false;
                    context.read<ArticleBloc>().update(article);
                  },
                ).show(context);
              }
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    ArticleImagePreview(
                      imageProvider: imageProvider,
                      maxHeight: maxHeight,
                    ),
                    _ReviewButton(article: article),
                  ],
                ),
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
                      if (metadata.desc != null) const SizedBox(height: 4),
                      Align(
                        alignment: Alignment.centerRight,
                        child: Text(
                          "Added by ${article.creator} • ${article.createdAt?.relativeTime ?? ""}",
                          maxLines: 2,
                          style: Theme.of(context).textTheme.labelMedium,
                          overflow: TextOverflow.ellipsis,
                        ),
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

class _ReviewButton extends StatelessWidget {
  final Article article;

  const _ReviewButton({
    required this.article,
  });

  @override
  Widget build(BuildContext context) {
    final isAdmin = GetIt.instance.get<SessionPref>().isManager();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Visibility(
          visible: !article.isApproved && !isAdmin,
          child: Container(
            padding: EdgeInsets.all(8),
            alignment: Alignment.centerRight,
            child: _reviewButton(context, "Pending Approval"),
          ),
        ),
        Visibility(
          visible: !article.isApproved && isAdmin,
          child: Container(
            padding: EdgeInsets.all(8),
            alignment: Alignment.centerRight,
            child: PopupMenuButton<int>(
              itemBuilder: (context) => [
                PopupMenuItem<int>(
                  value: 0,
                  child: Text(
                    "Approve",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
                PopupMenuItem<int>(
                  value: 1,
                  child: Text(
                    "Reject",
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ),
              ],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              child: _reviewButton(context, "Review"),
              onSelected: (value) {
                if (value == 0) {
                  AnalyticsEvent.articleApprove.logEvent();
                  article.isApproved = true;
                  context.read<ArticleBloc>().update(article);
                } else if (value == 1) {
                  AnalyticsEvent.articleReject.logEvent();
                  article.isApproved = false;
                  context.read<ArticleBloc>().update(article);
                }
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _reviewButton(BuildContext context, String action) {
    return Container(
      margin: EdgeInsets.all(4),
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).colorScheme.surface,
          width: 1,
        ),
        color: Colors.red,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        action,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: Theme.of(context).colorScheme.surface,
            ),
      ),
    );
  }
}
