import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/calendar_event.dart';

class CalendarCard extends StatelessWidget {
  final CalendarEventData event;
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
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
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
