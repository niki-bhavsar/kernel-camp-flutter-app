import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_event.dart';
import 'package:kernel_camp/screens/notification_journey/bloc/notification_state.dart';
import 'package:kernel_camp/screens/notification_journey/notification_block.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import 'package:sticky_headers/sticky_headers.dart';
import 'package:kernel_camp/data/entity/model/norification.dart';

class NotificationPage extends StatelessWidget {
  final Map<String, String> _filter = {};
  NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NotificationBlock(
        notificationRepository: GetIt.instance.get<NotificationRepository>(),
      )..add(FetchNotificationList(filters: _filter)),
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
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text(
              'Clear all',
              style: TextStyle(
                color: Colors.redAccent,
                fontSize: 18.0, // Adjust font size if needed
              ),
            ),
          )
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
            var timeCardDates = bloc.timeCards.keys.toList();
            if (timeCardDates.isEmpty) {
              return StateView(
                title: 'timeTrackerJourney_timeTracker_title'.tr(),
                message: 'timeTrackerJourney_timeTracker_noData'.tr(),
              );
            } else {
              return _NotificationList(
                filter: filter,
              );
            }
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
}

class _NotificationList extends StatelessWidget {
  final Map<String, String> filter;

  const _NotificationList({
    required this.filter,
  });

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<NotificationBlock>();
    var timeCardDates = bloc.timeCards.keys.toList();

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: ListView.builder(
              itemCount: timeCardDates.length,
              shrinkWrap: true,
              itemBuilder: (BuildContext context, int index) {
                final date = timeCardDates[index];
                final timeCards = bloc.timeCards[date] ?? [];
                return StickyHeader(
                  header: Container(
                      color: Colors.transparent,
                      height: 50.0,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 10),
                      alignment: Alignment.centerLeft,
                      child: Row(
                        children: <Widget>[
                          Text(
                            date,
                            textAlign: TextAlign.left,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(
                                    fontWeight: FontWeight.w600,
                                    color: appCustomLightGray),
                          ),
                          const Spacer(),
                          // Text(
                          //   "${total.toString()} \n hours",
                          //   textAlign: TextAlign.center,
                          //   style: Theme.of(context)
                          //       .textTheme
                          //       .titleSmall
                          //       ?.copyWith(
                          //           fontWeight: FontWeight.w600,
                          //           color: appCustomLightGray),
                          // ),
                        ],
                      )),
                  content: ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 1),
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemCount: timeCards.length,
                    itemBuilder: (BuildContext context, int index) {
                      return _NotificationCard(
                        timeCard: timeCards[index],
                      );
                    },
                  ),
                );
              }),
        )
      ],
    );
  }
}

class _NotificationCard extends StatelessWidget {
  final NotificationCard timeCard;

  const _NotificationCard({required this.timeCard});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: appCustomLightestGray,
      elevation: 1.0,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: 3),
        // to expand
        title: Text(
          timeCard.prjName ?? "",
          style: Theme.of(context)
              .textTheme
              .titleMedium
              ?.copyWith(fontWeight: FontWeight.w400),
        ),
        subtitle: Text(
          timeCard.taskTitle ?? "",
          style: Theme.of(context)
              .textTheme
              .titleSmall
              ?.copyWith(fontWeight: FontWeight.w300, color: appCustomDarkGray),
        ),
        leading: Container(
          width: 40, // adjust the width as needed
          alignment: Alignment.center,
          child: SvgPicture.asset(
            Assets.icCelebration,
            width: 40,
            height: 40,
            colorFilter: const ColorFilter.mode(
              appCustomGreenColor,
              BlendMode.dstIn,
            ),
          ),
        ),
      ),
    );
  }
}
