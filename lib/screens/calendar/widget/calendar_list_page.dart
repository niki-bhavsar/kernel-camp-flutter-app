import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/calendar_event.dart';

import 'calendar_card.dart';

class CalendarListPage extends StatelessWidget {
  final List<CalendarEvent> events;

  const CalendarListPage({
    super.key,
    required this.events,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 1),
        itemCount: events.length,
        itemBuilder: (BuildContext context, int index) {
          return CalendarCard(event: events[index]);
        },
        separatorBuilder: (context, index) {
          return const SizedBox(height: 0);
        },
      ),
    );
  }
}
