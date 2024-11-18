import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/calendar_event.dart';
import 'package:kernel_camp/screens/calendar/widget/calendar_card.dart';

class HomeListPage extends StatelessWidget {
  final List<CalendarEvent> eventArray;

  const HomeListPage({super.key, required this.eventArray});

  @override
  Widget build(BuildContext context) {
    return _HomeListView(eventArray: eventArray);
  }
}

class _HomeListView extends StatelessWidget {
  final List<CalendarEvent> eventArray;

  const _HomeListView({required this.eventArray});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      itemCount: eventArray.length,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (BuildContext context, int index) {
        return CalendarCard(
          event: eventArray[index],
          onPressed: () {
            context.navigateAndPush(AppRoute.calendar);
          },
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 8);
      },
    );
  }
}
