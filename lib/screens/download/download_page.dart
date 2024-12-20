import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/app/app_constant.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/theme/typography.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';

import 'widget/download_card.dart';
import 'widget/download_hyper_link.dart';

class DownloadPage extends StatelessWidget {
  const DownloadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: double.infinity,
          color: Theme.of(context).colorScheme.surface,
        ),
        SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Image.asset(
            Assets.imgDownloadBackground,
            fit: BoxFit.cover,
          ),
        ),
        _DownloadScaffold(),
      ],
    );
  }
}

class _DownloadScaffold extends StatelessWidget {
  const _DownloadScaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Image.asset(
          Assets.appLogoRectangle2,
          width: 144,
        ),
        toolbarHeight: 96,
        actions: [
          SizedBox(
            width: 144,
            child: FilledButton(
              onPressed: () {
                context.navigateAndReplace(AppRoute.login);
              },
              child: Text('downloadScreen_button_labelLogin'.tr()),
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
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
            ),
          ),
          Container(
            color: Theme.of(context).colorScheme.primary,
            width: double.infinity,
            alignment: Alignment.center,
            padding: EdgeInsets.symmetric(horizontal: 48, vertical: 28),
            child: LayoutBuilder(builder: (context, constrains) {
              if (constrains.maxWidth < 600) {
                return Column(
                  children: buildFooter(context, isMobile: true),
                );
              }
              return Row(
                children: buildFooter(context),
              );
            }),
          )
        ],
      ),
    );
  }

  List<Widget> buildFooter(BuildContext context, {bool isMobile = false}) {
    return [
      DownloadHyperLink(
        title: AppConstant.copyright,
        link: "https://www.kernelequity.com/",
      ),
      SizedBox(width: 16, height: 16),
      if (!isMobile) Spacer(),
      DownloadHyperLink(
        title: AppConstant.supportEmail,
        link: "mailto:${AppConstant.supportEmail}",
      ),
      SizedBox(width: 16, height: 16),
      DownloadHyperLink(
        title: "privacy",
        link: "${AppConstant.webLink}/privacy-policy",
      ),
      SizedBox(width: 16, height: 16),
      DownloadHyperLink(
        title: "terms",
        link: "${AppConstant.webLink}/terms-of-service",
      ),
    ];
  }
}
