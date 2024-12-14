import 'package:flutter/material.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

class DownloadHyperLink extends StatelessWidget {
  final String title;
  final String link;

  const DownloadHyperLink({
    super.key,
    required this.title,
    required this.link,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        UrlLauncherUtil.openUrl(link);
      },
      child: Text(
        title,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onPrimary,
            ),
      ),
    );
  }
}
