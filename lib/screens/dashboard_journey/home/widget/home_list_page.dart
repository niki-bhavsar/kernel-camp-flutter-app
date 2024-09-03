import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import '../../../../data/entity/model/calendar_event.dart';
import '../../../../theme/colors.dart';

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
    return Expanded(
        child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            itemCount:eventArray.length,
            itemBuilder: (BuildContext context, int index) {
              return _HomeCard(event: eventArray[index],);
              },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 0);
        },
      )
    );
  }
}

class _HomeCard extends StatelessWidget {
  final CalendarEvent event;
  const _HomeCard({required this.event});
  @override
  Widget build(BuildContext context) {
    return Card(
      color: appCustomLightBlueColor,
      elevation: 1.0,
      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: 1), // to expand
        title:Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              height: 5,
              width: 5,
              decoration:  BoxDecoration(color: Theme.of(context).colorScheme.primary, shape: BoxShape.circle),
            ),
            const SizedBox(width: 5),
            Text(
              event.title ?? "",
              style: Theme
                  .of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(fontWeight: FontWeight.w300, color: Colors.black),
            ),
          ],
        ),
        onTap: () {
          context.navigateAndPush(AppRoute.calendarView);
        },
      ),
    );
  }
}

