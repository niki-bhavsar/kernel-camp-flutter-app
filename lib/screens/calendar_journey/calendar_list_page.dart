import 'package:flutter/material.dart';
import '../../data/entity/model/calendar_event.dart';
import '../../theme/colors.dart';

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
                  return _CalendarCard(eve: value[index]);
                },
                separatorBuilder: (context, index) {
                  return const SizedBox(height: 0);
                },
              );
            }));
  }
}

class _CalendarCard extends StatelessWidget {
  final CalendarEvent eve;
  const _CalendarCard({required this.eve});
  @override
  Widget build(BuildContext context) {
    return Card(
      color: appCustomLightBlueColor,
      elevation: 1.0,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: 1), // to expand
        title: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 5,
              width: 5,
              decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  shape: BoxShape.circle),
            ),
            const SizedBox(width: 5),
            Text(
              eve.title ?? "",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w300, color: Colors.black),
            ),
          ],
        ),
        onTap: () {},
      ),
    );
  }
}
