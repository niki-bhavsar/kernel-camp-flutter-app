import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kernel_camp/theme/assets.dart';

class HolidayFilterPage extends StatefulWidget {
  final Map<String, String> filter;

  const HolidayFilterPage({
    required this.filter,
    super.key,
  });

  @override
  State<HolidayFilterPage> createState() => _HolidayFilterPageState();
}

Map<String, String> locationMap = {
  '1': 'holidayJourney_holiday_filter_nashville'.tr(),
  '2': 'holidayJourney_holiday_filter_baroda'.tr()
};

String getLocationName(String id) {
  return locationMap[id] ?? "";
}

String getLocationId(String location) {
  return locationMap.entries.firstWhere((element) => element.value == location).key;
}

class _HolidayFilterPageState extends State<HolidayFilterPage> {
  List<String> getHolidayYears() {
    DateTime dateTime = DateTime.now();
    bool isDecember = dateTime.month == 12;
    int year = dateTime.year + (isDecember ? 1 : 0);
    return List.generate(4, (i) => (year - i).toString());
  }

  @override
  Widget build(BuildContext context) {
    final yearArray = getHolidayYears();
    final locationArray = locationMap.values.toList();
    return Column(mainAxisSize: MainAxisSize.min, children: <Widget>[
      Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.all(20),
        child: Text(
          'holidayJourney_holiday_filter_title'.tr(),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
      ),
      Container(
          alignment: Alignment.topLeft,
          padding: const EdgeInsets.only(left: 20),
          child: Row(
            children: <Widget>[
              SvgPicture.asset(
                Assets.icMap,
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 4),
              Text(
                'holidayJourney_holiday_filter_location'.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              )
            ],
          )),
      Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.only(left: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.start,
          children: List<Widget>.generate(
            locationMap.length,
            (int index) {
              final id = getLocationId(locationArray[index]);
              return ChoiceChip(
                checkmarkColor: Theme.of(context).colorScheme.onPrimary,
                selectedColor: Theme.of(context).colorScheme.primary,
                label: Text(
                  locationArray[index],
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: widget.filter["officeId"] == id
                            ? Theme.of(context).colorScheme.onPrimary
                            : Theme.of(context).colorScheme.primary,
                      ),
                ),
                selected: widget.filter["officeId"] == id,
                onSelected: (bool selected) {
                  setState(() {
                    widget.filter["officeId"] = id;
                  });
                },
              );
            },
          ).toList(),
        ),
      ),
      Container(
          padding: const EdgeInsets.only(left: 20, top: 24),
          child: Row(
            children: <Widget>[
              SvgPicture.asset(
                Assets.icCalendar,
                width: 24,
                height: 24,
              ),
              const SizedBox(width: 4),
              Text(
                'holidayJourney_holiday_filter_year'.tr(),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
              )
            ],
          )),
      Container(
        alignment: Alignment.topLeft,
        padding: const EdgeInsets.only(left: 20),
        child: Wrap(
          spacing: 10,
          alignment: WrapAlignment.start,
          children: List<Widget>.generate(
            yearArray.length,
            (int index) {
              return ChoiceChip(
                checkmarkColor: Theme.of(context).colorScheme.onPrimary,
                selectedColor: Theme.of(context).colorScheme.primary,
                iconTheme: IconThemeData(color: Theme.of(context).colorScheme.onPrimary),
                label: Text(
                  yearArray[index],
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w400,
                        color: widget.filter["year"] == yearArray[index]
                            ? Theme.of(context).colorScheme.onPrimary
                            : Theme.of(context).colorScheme.primary,
                      ),
                ),
                selected: widget.filter["year"] == yearArray[index],
                onSelected: (bool selected) {
                  setState(() {
                    widget.filter["year"] = yearArray[index];
                  });
                },
              );
            },
          ).toList(),
        ),
      ),
      SizedBox(height: 16),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Divider(
          color: Theme.of(context).colorScheme.outline, //appCustomLightGray,
          thickness: 1,
        ),
      ),
      SizedBox(height: 16),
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
                  },
                  child: Text('filter_reset_button_title'.tr().toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.primary))),
            ),
            const SizedBox(width: 16),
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
                        fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.surface)),
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 16)
    ]);
  }
}
