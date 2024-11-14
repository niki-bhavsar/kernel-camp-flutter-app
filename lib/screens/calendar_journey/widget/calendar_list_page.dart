import 'package:flutter/material.dart';

import '../../../data/entity/model/calendar_event.dart';

class CalendarListPage extends StatelessWidget {
  final ValueNotifier<List<CalendarEvent>> selectedEvents;

  const CalendarListPage({super.key, required this.selectedEvents});

  @override
  Widget build(BuildContext context) {
    return _CalendarListView(selectedEvents: selectedEvents);
  }
}

class _CalendarListView extends StatelessWidget {
  final ValueNotifier<List<CalendarEvent>> selectedEvents;

  const _CalendarListView({required this.selectedEvents});

  @override
  Widget build(BuildContext context) {
    return Expanded(
        child: ValueListenableBuilder<List<CalendarEvent>>(
            valueListenable: selectedEvents,
            builder: (context, value, _) {
              return ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 1),
                itemCount: value.length,
                itemBuilder: (BuildContext context, int index) {
                  return CalendarCard(event: value[index]);
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(height: 0);
                },
              );
            }));
  }
}

class CalendarCard extends StatelessWidget {
  final CalendarEvent event;
  final VoidCallback? onPressed;

  const CalendarCard({
    super.key,
    required this.event,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ListTile(
        onTap: onPressed,
        tileColor: Theme.of(context).colorScheme.onInverseSurface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        minLeadingWidth: 6,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        leading: Container(
          height: 6,
          width: 6,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            shape: BoxShape.circle,
          ),
        ),
        title: Text(
          event.title ?? "",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w400,
              ),
        ),
      ),
    );
  }
}
