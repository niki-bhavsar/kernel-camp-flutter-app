import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_event.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_state.dart';
import 'package:kernel_camp/screens/notification_journey/notification_block.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

class NotificationPage extends StatelessWidget {
  final Map<String, String> _filter = {};
  NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationBlock(
        notificationRepository: GetIt.instance.get<NotificationRepository>(),
      )..add(FetchNotificationList()),
      child: _NotificationScaffold(_filter),
    );
    // return _NotificationScaffold(_filter);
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
        actions: [
          BlocBuilder<NotificationBlock, NotificationState>(
              builder: (context, state) {
            if (state is NotificationResultState) {
              var bloc = context.read<NotificationBlock>();
              if (bloc.timeCards.isNotEmpty) {
                return TextButton(
                    onPressed: () {
                      _showDeleteAllNotification(context);
                    },
                    child: const Text(
                      'Clear all',
                      style: TextStyle(
                        color: Colors.redAccent,
                        fontSize: 18.0, // Adjust font size if needed
                      ),
                    ));
              }
            } else {
              // Return an empty container when no data is available
              return Container();
            }
            return Container();
          })
        ],
      ),
      body: BlocConsumer<NotificationBlock, NotificationState>(
        listener: (context, state) {
          if (state is NotificationErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is NotificationResultState) {
            var bloc = context.read<NotificationBlock>();
            if (bloc.timeCards.isEmpty) {
              return StateView(
                title: 'stateView_message'.tr(),
                message: 'notificationJourney_notification_nofound'.tr(),
              );
            }

            return ListView.builder(
              itemCount: bloc.timeCards.length,
              itemBuilder: (context, index) {
                Map<String, dynamic> notification = bloc.timeCards[index];
                return _NotificationCard(timeCard: notification);
              },
            );

            // }
          } else if (state is NotificationErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              message: state.error,
            );
          }
          return ProgressView(
            isLoading: state is NotificationLoadingState,
            child: const SizedBox(),
          );
        },
      ),
    );
  }

  Future<void> _showDeleteAllNotification(BuildContext rootContext) {
    return showDialog<void>(
      context: rootContext,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'notificationJourney_deleteAllNotificationdialog_title'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          content: Text(
            'notificationJourney_deleteNotificationDialog_message'.tr(),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: Text('dialog_button_labelCancel'.tr().toUpperCase()),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: Text('dialog_button_labelYes'.tr().toUpperCase()),
              onPressed: () async {
                Navigator.of(context).pop();
                rootContext
                    .read<NotificationBlock>()
                    .add(DeleteNotificationList());
              },
            ),
          ],
        );
      },
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final Map<String, dynamic> timeCard;
  const _NotificationCard({required this.timeCard});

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
    final sessionPref = GetIt.instance.get<SessionPref>();
    String userId = (timeCard['data']['user_id']).toString();
    String notificationType =
        timeCard['data']['action'].toString().toLowerCase();
    return Card(
      color: appCustomLightestGray,
      elevation: 1.0,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: ListTile(
          visualDensity: const VisualDensity(vertical: 3),
          // to expand
          title: Text(
            timeCard['title'] ?? "Test notification",
            style: Theme.of(context)
                .textTheme
                .titleMedium
                ?.copyWith(fontWeight: FontWeight.w400),
          ),
          subtitle: Text(
            timeCard['message'] ?? "notification message",
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w300, color: appCustomDarkGray),
          ),
          leading: Container(
            width: 40, // adjust the width as needed
            alignment: Alignment.center,
            child: SvgPicture.asset(
              notificationType.contains("birthday")
                  ? Assets.icBirthday
                  : notificationType.contains("anniversary")
                      ? Assets.icCelebration
                      : notificationType.contains("timecard")
                          ? Assets.icMissingHours
                          : notificationType.contains("timeoff")
                          ? Assets.icTimeOffNotification : Assets.icGeneral,
              width: 40,
              height: 40,
              colorFilter: const ColorFilter.mode(
                appCustomGreenColor,
                BlendMode.dstIn,
              ),
            ),
          ),
          trailing: Text(
            calculateTimeAgo(timeCard['created_at'].toDate()),
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w300, color: appCustomDarkGray),
          ),
          onTap: () => {
                if (notificationType.contains("birthday") ||
                    notificationType.contains("anniversary"))
                  {
                    if (userId != sessionPref.getUserId())
                      {
                        context.navigateAndPush2(
                            AppRoute.profile, userId.toString())
                      }
                  }
                else if (notificationType.contains("timecard"))
                  {context.navigateAndPush(AppRoute.timeTracker)}
                else if (notificationType.contains("timeoff"))
                  {context.navigateAndPush(AppRoute.timeOffTracker)}
              }),
    );
  }
}
