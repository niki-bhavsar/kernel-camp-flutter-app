import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/holiday.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:kernel_camp/util/intl_util.dart';

class HolidayCard extends StatelessWidget {
  final Holiday holiday;

  const HolidayCard({super.key, required this.holiday});

  @override
  Widget build(BuildContext context) {
    Color dateColor;
    DateTime todayDate = DateTime.now();

    if (holiday.holidayDate.compareTo(todayDate) > 0) {
      dateColor = Theme.of(context).colorScheme.primaryContainer;
    } else {
      dateColor = appCustomPinkColor;
    }
    return Card(
      color: Theme.of(context).colorScheme.onInverseSurface,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        visualDensity: const VisualDensity(vertical: 3),
        // to expand
        title: Text(
          holiday.title ?? "",
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w500),
        ),
        subtitle: Text(
          IntlUtil.getWeekDay(holiday.holidayDate) ?? "", //"Monday",
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w300, color: Theme.of(context).colorScheme.inverseSurface),
        ),
        leading: Container(
          decoration: BoxDecoration(
            border: Border.all(color: Theme.of(context).colorScheme.surface, width: 1),
            color: dateColor,
            borderRadius: BorderRadius.circular(8),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            children: [
              Text(
                holiday.holidayDate.day.toString(),
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w600, color: Colors.black),
              ),
              Text(
                IntlUtil.getMonth(holiday.holidayDate) ?? "", //"Jan"
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(fontWeight: FontWeight.w300, color: Colors.black),
              )
            ],
          ),
        ),
        onTap: () {
          showAlert(context, holiday);
        },
      ),
    );
  }

  void showAlert(BuildContext context, Holiday holiday) {
    final days = IntlUtil.daysBetween(DateTime.now(), holiday.holidayDate);
    if (days >= 1) {
      context.showSnackBar('$days day(s) until the ${holiday.title}');
    } else {
      context.showSnackBar('holidayJourney_holiday_enjoy_message'.tr());
    }
  }
}
