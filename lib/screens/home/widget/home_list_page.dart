import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/calendar_event.dart';
import 'package:kernel_camp/screens/calendar/widget/calendar_card.dart';

import '../bloc/home_event.dart';
import '../home_bloc.dart';

class HomeListPage extends StatelessWidget {
  final List<CalendarEvent> events;

  const HomeListPage({super.key, required this.events});

  @override
  Widget build(BuildContext context) {
    if (events.isEmpty) {
      return Card(
        margin: const EdgeInsets.symmetric(horizontal: 8),
        clipBehavior: Clip.hardEdge,
        child: InkWell(
          onTap: () {
            context.navigateAndPush(AppRoute.calendar);
          },
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Center(
              child: Text(
                'dashboardJourney_homeScreen_TodayEvent_noData'.tr(),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ),
        ),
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
