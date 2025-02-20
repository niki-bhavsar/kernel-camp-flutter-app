import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/calendar_event.dart';
import 'package:kernel_camp/screens/calendar/widget/calendar_card.dart';
import 'package:kernel_camp/screens/calendar/widget/calendar_empty_view.dart';

import '../bloc/home_event.dart';
import '../home_bloc.dart';

class HomeListPage extends StatelessWidget {
  final List<CalendarEventData> events;

  const HomeListPage({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return CalendarEmptyView(
        onTap: () {
          context.navigateAndPush(AppRoute.calendar);
        },
        message: 'dashboardJourney_homeScreen_TodayEvent_noData'.tr(),
      );
    }
    return ListView.separated(
      shrinkWrap: true,
      itemCount: events.length,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return CalendarCard(
          event: events[index],
          onPressed: () async {
            await context.navigateAndPush(AppRoute.calendar);
            if (context.mounted) {
              context.read<HomeBloc>().add(HomeFetchDashboardDataEvent());
            }
          },
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 8);
      },
    );
  }
}
