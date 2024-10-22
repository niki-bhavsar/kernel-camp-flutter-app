import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_event.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_state.dart';
import 'package:kernel_camp/screens/notification_journey/widget/notification_card.dart';
import 'package:kernel_camp/screens/notification_journey/widget/notification_state_view.dart';
import 'notification_bloc.dart';

class NotificationPage extends StatelessWidget {
  final Map<String, String> _filter = {};

  NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationBloc(
        notificationRepository: GetIt.instance.get<NotificationRepository>(),
      )..add(FetchNotificationEvent()),
      child: _NotificationScaffold(_filter),
    );
  }
}

class _NotificationScaffold extends StatelessWidget {
  final Map<String, String> filter;

  const _NotificationScaffold(this.filter);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('notificationJourney_notification_title'.tr()),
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
