import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

import '../state/notification_state.dart';

class NotificationStateView extends StatelessWidget {
  final NotificationState state;

  const NotificationStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is NotificationLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    }
    return StateView(
      icon: Assets.icNoData,
      title: 'notificationScreen_emptyError_title'.tr(),
      message: 'notificationScreen_emptyError_message'.tr(),
    );
  }
}
