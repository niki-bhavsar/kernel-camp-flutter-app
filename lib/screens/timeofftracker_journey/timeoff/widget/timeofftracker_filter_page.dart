import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class TimeOffTrackerFilterPage extends StatefulWidget {
  final Map<String, String> filter;

  const TimeOffTrackerFilterPage({
    required this.filter,
    super.key,
  });

  @override
  State<TimeOffTrackerFilterPage> createState() =>
      _TimeOffTrackerFilterPageState();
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
    return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(20),
            child: Text('timeOffJourney_timeOffFilter_title'.tr(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.primary)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Text('timeOffJourney_timeOffFilter_showLeave'.tr(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant)),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 10,
              alignment: WrapAlignment.start,
              children: List<Widget>.generate(
                leaveArray.length,
                (int index) {
                  return ChoiceChip(
                    selectedColor: Theme.of(context).colorScheme.primary,
                    label: Text(leaveArray[index],
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w400)),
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
          ),
          Container(
              padding: const EdgeInsets.only(left: 20, top: 20),
              child: Text('timeOffJourney_timeOffFilter_leaveStatus'.tr(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 10,
              alignment: WrapAlignment.start,
              children: List<Widget>.generate(
                statusArray.length,
                (int index) {
                  return ChoiceChip(
                    selectedColor: Theme.of(context).colorScheme.primary,
                    label: Text(statusArray[index],
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w400)),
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
          ),
          Container(
              padding: const EdgeInsets.only(left: 20, top: 20),
              child: Text('timeOffJourney_timeOffFilter_leaveType'.tr(),
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant))),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Wrap(
              spacing: 10,
              alignment: WrapAlignment.start,
              children: List<Widget>.generate(
                typeArray.length,
                (int index) {
                  return ChoiceChip(
                    selectedColor: Theme.of(context).colorScheme.primary,
                    label: Text(typeArray[index],
                        style: Theme.of(context)
                            .textTheme
                            .titleSmall
                            ?.copyWith(fontWeight: FontWeight.w400)),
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
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Divider(
              color:
                  Theme.of(context).colorScheme.outline, //appCustomLightGray,
              thickness: 1,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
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
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color:
                                      Theme.of(context).colorScheme.primary))),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    onPressed: () {
                      Navigator.pop(context, widget.filter);
                    },
                    child: Text('filter_submit_button_title'.tr().toUpperCase(),
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).colorScheme.surface)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16)
        ]);
  }
}
