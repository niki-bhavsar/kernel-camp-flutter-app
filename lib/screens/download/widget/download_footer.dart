import 'package:flutter/material.dart';
import 'package:kernel_camp/app/app_constant.dart';

import 'download_hyper_link.dart';

class DownloadFooter extends StatelessWidget {
  final bool isMobile;

  const DownloadFooter({
    super.key,
    required this.isMobile,
  });

  @override
  Widget build(BuildContext context) {
    final children = [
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

    return isMobile ? Column(children: children) : Row(children: children);
  }
}
