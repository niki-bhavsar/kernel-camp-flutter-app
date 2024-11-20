import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/firebase/analytics.dart';

class TimeOffTrackerFilterPage extends StatefulWidget {
  final Map<String, String> filter;

  const TimeOffTrackerFilterPage({
    required this.filter,
    super.key,
  });

  @override
  State<TimeOffTrackerFilterPage> createState() => _TimeOffTrackerFilterPageState();

  static Future show(BuildContext context, Map<String, String> filter) {
    // Log analytics screen view
    AnalyticsScreen.timeOffFilter.logScreenView();

    // UI Widgets
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return TimeOffTrackerFilterPage(filter: Map<String, String>.from(filter));
      },
    );
  }
}

List<String> leaveArray = [
  'timeOffJourney_timeOffFilter_upcoming'.tr(),
  'timeOffJourney_timeOffFilter_past'.tr()
];
List<String> statusArray = [
  'timeOffJourney_timeOffFilter_approved'.tr(),
  'timeOffJourney_timeOffFilter_cancelled'.tr(),
  'timeOffJourney_timeOffFilter_declined'.tr(),
  'timeOffJourney_timeOffFilter_pending'.tr()
];
List<String> typeArray = [
  'timeOffJourney_timeOffFilter_fullDay'.tr(),
  'timeOffJourney_timeOffFilter_halfDay'.tr()
];

class _TimeOffTrackerFilterPageState extends State<TimeOffTrackerFilterPage> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 8),
            Text(
              'timeOffJourney_timeOffFilter_title'.tr(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.primary,
                  ),
            ),
            const SizedBox(height: 16),
            Text(
              'timeOffJourney_timeOffFilter_showLeave'.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            Wrap(
              spacing: 10,
              alignment: WrapAlignment.start,
              children: List<Widget>.generate(
                leaveArray.length,
                (int index) {
                  return ChoiceChip(
                    checkmarkColor: Theme.of(context).colorScheme.onPrimary,
                    selectedColor: Theme.of(context).colorScheme.primary,
                    label: Text(
                      leaveArray[index],
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: widget.filter["leave"] == leaveArray[index]
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    selected: widget.filter["leave"] == leaveArray[index],
                    onSelected: (bool selected) {
                      setState(() {
                        widget.filter["leave"] = leaveArray[index];
                      });
                    },
                  );
                },
              ).toList(),
            ),
            const SizedBox(height: 16),
            Text(
              'timeOffJourney_timeOffFilter_leaveStatus'.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            Wrap(
              spacing: 10,
              alignment: WrapAlignment.start,
              children: List<Widget>.generate(
                statusArray.length,
                (int index) {
                  return ChoiceChip(
                    checkmarkColor: Theme.of(context).colorScheme.onPrimary,
                    selectedColor: Theme.of(context).colorScheme.primary,
                    label: Text(
                      statusArray[index],
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: widget.filter["status"] == statusArray[index]
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    selected: widget.filter["status"] == statusArray[index],
                    onSelected: (bool selected) {
                      setState(() {
                        widget.filter["status"] = statusArray[index];
                      });
                    },
                  );
                },
              ).toList(),
            ),
            const SizedBox(height: 16),
            Text(
              'timeOffJourney_timeOffFilter_leaveType'.tr(),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            Wrap(
              spacing: 10,
              alignment: WrapAlignment.start,
              children: List<Widget>.generate(
                typeArray.length,
                (int index) {
                  return ChoiceChip(
                    checkmarkColor: Theme.of(context).colorScheme.onPrimary,
                    selectedColor: Theme.of(context).colorScheme.primary,
                    label: Text(
                      typeArray[index],
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: widget.filter["type"] == typeArray[index]
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    selected: widget.filter["type"] == typeArray[index],
                    onSelected: (bool selected) {
                      setState(() {
                        widget.filter["type"] = typeArray[index];
                      });
                    },
                  );
                },
              ).toList(),
            ),
            Divider(
              color: Theme.of(context).colorScheme.outline, //appCustomLightGray,
              thickness: 1,
            ),
            Row(
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    onPressed: () {
                      widget.filter.clear();
                      Navigator.pop(context, widget.filter);
                    },
                    child: Text(
                      'filter_reset_button_title'.tr().toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(
                          Radius.circular(8),
                        ),
                      ),
                    ),
                    onPressed: () {
                      Navigator.pop(context, widget.filter);
                    },
                    child: Text(
                      'filter_submit_button_title'.tr().toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.surface),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16)
          ]),
    );
  }
}
