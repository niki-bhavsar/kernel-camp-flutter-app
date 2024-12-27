import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/app/app_constant.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/theme/typography.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

import 'download_card.dart';

class DownloadPageLarge extends StatelessWidget {
  const DownloadPageLarge({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.fitWidth,
            child: Text(
              'app_name'.tr(),
              style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontSize: 72,
                    color: Theme.of(context).colorScheme.primary,
                    fontFamily: AppTypography.baskerVilleFont,
                    fontWeight: FontWeight.w600,
                  ),
              maxLines: 2,
            ),
          ),
          SizedBox(height: 24),
          FittedBox(
            fit: BoxFit.fitWidth,
            child: Text(
              'downloadScreen_title'.tr(),
              style: Theme.of(context).textTheme.displayLarge,
              maxLines: 2,
            ),
          ),
          SizedBox(height: 16),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 720,
            ),
            child: Text(
              'downloadScreen_subtitle'.tr(),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 16),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 720,
            ),
            child: Text(
              'downloadScreen_tagline'.tr(),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 24),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            runAlignment: WrapAlignment.center,
            spacing: 16,
            runSpacing: 16,
            children: [
              DownloadCard(
                downloadIcon: Assets.icDownloadAppStore,
                onTap: () {
                  UrlLauncherUtil.openUrl(AppConstant.appStoreLink);
                },
              ),
              DownloadCard(
                downloadIcon: Assets.icDownloadPlayStore,
                onTap: () {
                  UrlLauncherUtil.openUrl(AppConstant.playStoreLink);
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}
