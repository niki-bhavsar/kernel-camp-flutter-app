import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/notification.dart' as model;
import 'package:kernel_camp/firebase/messaging.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';

class NotificationCard extends StatelessWidget {
  final model.Notification notification;

  const NotificationCard({super.key, required this.notification});

  String calculateTimeAgo(DateTime dateTime) {
    final currentTime = DateTime.now();
    final difference = currentTime.difference(dateTime);

    if (difference.inMinutes < 60) {
      return '${difference.inMinutes} minutes ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours} hours ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays} days ago';
    } else {
      return DateFormat('MMMM d, yyyy').format(dateTime);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        tileColor: Theme.of(context).colorScheme.onInverseSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: Text(
          notification.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w500,
              ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(
              notification.message,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.w400,
                  ),
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 2),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                calculateTimeAgo(notification.createAt),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ),
          ],
        ),
        leading: _notificationIcon(),
        onTap: () {
          _handleNotificationClick(context);
        },
      ),
    );
  }

  Widget _notificationIcon() {
    switch (notification.data['action']) {
      case Messaging.birthdayNotificationSelf:
      case Messaging.birthdayNotificationOther:
        return _circleProfileAvatar(
          notification.icon,
          Assets.icBirthday,
        );
      case Messaging.workAnniversaryNotificationSelf:
      case Messaging.workAnniversaryNotificationOthers:
        return _circleProfileAvatar(
          notification.icon,
          Assets.icCelebration,
        );
      case Messaging.leaveNotification:
        return _circleProfileAvatar(
          notification.icon,
          Assets.icGeneral,
        );
      case Messaging.missingTimeCardNotification:
        return _svgNotificationIcon(asset: Assets.icMissingHours);
      case Messaging.holidayNotification:
      case Messaging.albumAnniversaryNotification:
      case Messaging.newAlbumNotification:
      default:
        return _svgNotificationIcon();
    }
  }

  _handleNotificationClick(BuildContext context) {
    switch (notification.data['action']) {
      case Messaging.birthdayNotificationSelf:
      case Messaging.birthdayNotificationOther:
      case Messaging.workAnniversaryNotificationSelf:
      case Messaging.workAnniversaryNotificationOthers:
      case Messaging.leaveNotification:
        context.navigateAndPush2(AppRoute.profile, notification.data['user_id'].toString());
        return;
      case Messaging.newAlbumNotification:
      case Messaging.albumAnniversaryNotification:
        UrlLauncherUtil.openUrl(notification.data['album_link'].toString());
        return;
      case Messaging.appUpdateNotification:
        UrlLauncherUtil.openStoreUrl();
        return;
      case Messaging.missingTimeCardNotification:
        context.navigateAndPush(AppRoute.timeTracker);
        return;
      default:
        return;
    }
  }

  Widget _svgNotificationIcon({String? asset}) {
    return Container(
      width: 48, // adjust the width as needed
      alignment: Alignment.center,
      child: SvgPicture.asset(asset ?? Assets.icGeneral),
    );
  }

  Widget _circleProfileAvatar(String? iconUrl, String asset) {
    return Stack(
      children: [
        SvgPicture.asset(
          asset,
          width: 48,
          height: 48,
        ),
        CircleProfileAvatar(
          size: 38.5,
          imageUrl: iconUrl,
          placeholderAsset: asset,
        ),
      ],
    );
  }
}
