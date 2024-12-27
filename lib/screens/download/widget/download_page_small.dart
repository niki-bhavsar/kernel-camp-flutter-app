import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/app/app_constant.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/theme/typography.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

import 'download_card.dart';

class DownloadPageSmall extends StatelessWidget {
  const DownloadPageSmall({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          FittedBox(
            fit: BoxFit.fitWidth,
            child: Text(
              'app_name'.tr(),
              style: Theme.of(context).textTheme.displayMedium?.copyWith(
                    color: Theme.of(context).colorScheme.primary,
                    fontFamily: AppTypography.baskerVilleFont,
                    fontWeight: FontWeight.w600,
                  ),
              maxLines: 2,
            ),
          ),
          SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.fitWidth,
            child: Text(
              'downloadScreen_title'.tr(),
              style: Theme.of(context).textTheme.titleMedium,
              maxLines: 2,
            ),
          ),
          SizedBox(height: 8),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 720,
            ),
            child: Text(
              'downloadScreen_subtitle'.tr(),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
              textAlign: TextAlign.center,
            ),
          ),
          SizedBox(height: 8),
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: 720,
            ),
            child: Text(
              'downloadScreen_tagline'.tr(),
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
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
              Center(
                child: DownloadCard(
                  downloadIcon: Assets.icDownloadAppStore,
                  height: 56,
                  onTap: () {
                    UrlLauncherUtil.openUrl(AppConstant.appStoreLink);
                  },
                ),
              ),
              Center(
                child: DownloadCard(
                  downloadIcon: Assets.icDownloadPlayStore,
                  height: 56,
                  onTap: () {
                    UrlLauncherUtil.openUrl(AppConstant.playStoreLink);
                  },
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
