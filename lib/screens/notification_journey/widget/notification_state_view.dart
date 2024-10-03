import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/notification_event.dart';
import '../bloc/notification_state.dart';
import '../notification_bloc.dart';

class NotificationStateView extends StatelessWidget {
  final NotificationState state;

  const NotificationStateView(
      {super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
      if (st is NotificationLoadingState) {
        return const ProgressView(
          isLoading: true,
          child:  SizedBox(),
        );
      } else if (st is NotificationErrorState) {
        return StateView(
          title: 'stateView_message'.tr(),
          message: st.error,
          action: 'tryAgain_button_title'.tr(),
          onAction: () {
            context.read<NotificationBloc>().add(FetchNotificationList());
          },
        );
      }

    return StateView(
        title: 'notificationJourney_notification_title'.tr(),
        message: 'notificationJourney_notification_nofound'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<NotificationBloc>().add(FetchNotificationList());
        });
  }
}
