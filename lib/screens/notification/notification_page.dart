import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';

import 'notification_bloc.dart';
import 'state/notification_state.dart';
import 'widget/notification_card.dart';
import 'widget/notification_state_view.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.notification.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => NotificationBloc(
        notificationRepository: context.read<NotificationRepository>(),
        contactRepository: context.read<ContactRepository>(),
      )..fetchNotifications(),
      child: _NotificationScaffold(),
    );
  }
}

class _NotificationScaffold extends StatelessWidget {
  const _NotificationScaffold();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('notificationScreen_title'.tr()),
        centerTitle: false,
      ),
      body: BlocConsumer<NotificationBloc, NotificationState>(
        listener: (context, state) {
          if (state is NotificationErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is NotificationResultState && state.list.isNotEmpty) {
            return ListView.builder(
              itemCount: state.list.length,
              itemBuilder: (context, index) {
                return NotificationCard(notification: state.list[index]);
              },
            );
          } else {
            return NotificationStateView(state: state);
          }
        },
      ),
    );
  }
}
