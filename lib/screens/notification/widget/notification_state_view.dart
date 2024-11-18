import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

import '../notification_bloc.dart';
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
    } else if (st is NotificationErrorState) {
      return StateView(
        title: 'common_unknownError_title'.tr(),
        message: st.error,
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<NotificationBloc>().fetchNotifications();
        },
      );
    }

    return StateView(
      title: 'notificationScreen_emptyError_title'.tr(),
      message: 'notificationScreen_emptyError_message'.tr(),
    );
  }
}
