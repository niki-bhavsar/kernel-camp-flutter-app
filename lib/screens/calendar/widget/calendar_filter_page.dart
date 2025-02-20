import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/firebase/analytics.dart';

class CalendarFilterPage extends StatefulWidget {
  final Map<String, bool> filter;

  const CalendarFilterPage({
    required this.filter,
    super.key,
  });

  @override
  State<CalendarFilterPage> createState() => _CalendarFilterPageState();

  static Future show(BuildContext context, Map<String, bool> filter) {
    // Log analytics screen view
    AnalyticsScreen.calendarFilter.logScreenView();
    // UI Widgets
    return showModalBottomSheet<void>(
      context: context,
      builder: (BuildContext context) {
        return CalendarFilterPage(filter: Map<String, bool>.from(filter));
      },
    );
  }
}

class _CalendarFilterPageState extends State<CalendarFilterPage> {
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
            'calendarScreen_calendarFilter_title'.tr(),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).colorScheme.primary,
                ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Checkbox(
                value: widget.filter["isAnniversary"] ?? false,
                onChanged: (bool? value) {
                  setState(() {
                    widget.filter["isAnniversary"] = value!;
                    if (value == false) {
                      widget.filter.remove("isAnniversary");
                    }
                  });
                },
              ),
              Text(
                'calendarScreen_anniversary'.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: widget.filter["isBirthday"] ?? false,
                onChanged: (bool? value) {
                  setState(() {
                    widget.filter["isBirthday"] = value!;
                    if (value == false) {
                      widget.filter.remove("isBirthday");
                    }
                  });
                },
              ),
              Text(
                'calendarScreen_birthday'.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: widget.filter["isHoliday"] ?? false,
                onChanged: (bool? value) {
                  setState(() {
                    widget.filter["isHoliday"] = value!;
                    if (value == false) {
                      widget.filter.remove("isHoliday");
                    }
                  });
                },
              ),
              Text(
                'calendarScreen_holiday'.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
          Row(
            children: [
              Checkbox(
                value: widget.filter["isLeave"] ?? false,
                onChanged: (bool? value) {
                  setState(() {
                    widget.filter["isLeave"] = value!;
                    if (value == false) {
                      widget.filter.remove("isLeave");
                    }
                  });
                },
              ),
              Text(
                'calendarScreen_leave'.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              ),
            ],
          ),
          const SizedBox(height: 16),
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
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                    ),
                  ),
                  onPressed: () {
                    widget.filter["isAnniversary"] = true;
                    widget.filter["isBirthday"] = true;
                    widget.filter["isHoliday"] = true;
                    widget.filter["isLeave"] = true;
                    Navigator.pop(context, widget.filter);
                  },
                  child: Text(
                    'filter_reset_button_title'.tr().toUpperCase(),
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.primary),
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
                        fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.surface),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16)
        ],
      ),
    );
  }
}
