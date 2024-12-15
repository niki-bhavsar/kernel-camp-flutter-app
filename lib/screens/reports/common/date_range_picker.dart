import 'package:flutter/material.dart';
import 'package:flutter_date_range_picker/flutter_date_range_picker.dart';

import 'date_range_field.dart';

class DateRangePicker extends StatelessWidget {
  final DateRange? selectedDateRange;
  final ValueChanged<DateRange?>? onDateRangeSelected;

  const DateRangePicker({
    super.key,
    this.selectedDateRange,
    this.onDateRangeSelected,
  });

  @override
  Widget build(BuildContext context) {
    return CustomDateRangeField(
      decoration: InputDecoration(
        label: Text("Report Date"),
        hintText: 'Please select a date range',
      ),
      onDateRangeSelected: (DateRange? value) {
        onDateRangeSelected?.call(value);
      },
      selectedDateRange: selectedDateRange,
      pickerBuilder: datePickerBuilder,
    );
  }

  Widget datePickerBuilder(
    BuildContext context,
    dynamic Function(DateRange?) onDateRangeChanged,
  ) {
    bool isPhone = MediaQuery.of(context).size.width < 600.0;

    Color color = Theme.of(context).colorScheme.primary;
    return DateRangePickerWidget(
      doubleMonth: !isPhone,
      initialDateRange: selectedDateRange,
      initialDisplayedDate: selectedDateRange?.start,
      onDateRangeChanged: onDateRangeChanged,
      theme: CalendarTheme(
        selectedColor: color,
        dayNameTextStyle: TextStyle(color: Colors.black45, fontSize: 10),
        inRangeColor: Color(0xFFD9EDFA),
        inRangeTextStyle: TextStyle(color: color),
        selectedTextStyle: TextStyle(color: Colors.white),
        todayTextStyle: TextStyle(fontWeight: FontWeight.bold),
        defaultTextStyle: TextStyle(color: Colors.black, fontSize: 12),
        radius: 10,
        tileSize: 40,
        disabledTextStyle: TextStyle(color: Colors.grey),
        quickDateRangeBackgroundColor: Color(0xFFFFF9F9),
        selectedQuickDateRangeColor: color,
      ),
      quickDateRanges: isPhone ? const [] : getQuickDateRanges(),
    );
  }

  List<QuickDateRange> getQuickDateRanges() {
    final now = DateTime.now();
    final firstDayOfThisMonth = DateTime(now.year, now.month, 1);
    final lastDayOfLastMonth = firstDayOfThisMonth.subtract(Duration(days: 1));
    final firstDayOfLastMonth = DateTime(lastDayOfLastMonth.year, lastDayOfLastMonth.month, 1);

    final currentWeekday = now.weekday; // 1 = Monday, 7 = Sunday
    final daysSinceSunday = currentWeekday % 7; // 0 if Sunday, else days since Sunday
    final startOfThisWeek = now.subtract(Duration(days: daysSinceSunday));
    // Find the last week's start and end
    final startOfLastWeek = startOfThisWeek.subtract(Duration(days: 7));
    final endOfLastWeek = startOfThisWeek.subtract(Duration(days: 1));

    return [
      QuickDateRange(
        label: 'This Week',
        dateRange: DateRange(
          startOfThisWeek,
          now,
        ),
      ),
      QuickDateRange(
        label: 'Last Week',
        dateRange: DateRange(
          startOfLastWeek,
          endOfLastWeek,
        ),
      ),
      QuickDateRange(
        label: 'This Month',
        dateRange: DateRange(
          DateTime(now.year, DateTime.now().month, 1),
          now,
        ),
      ),
      QuickDateRange(
        label: 'Last Month',
        dateRange: DateRange(
          firstDayOfLastMonth,
          lastDayOfLastMonth,
        ),
      ),
      QuickDateRange(
        label: 'Last 30 days',
        dateRange: DateRange(
          DateTime.now().subtract(const Duration(days: 30)),
          DateTime.now(),
        ),
      ),
      QuickDateRange(
        label: 'Last 90 days',
        dateRange: DateRange(
          DateTime.now().subtract(const Duration(days: 90)),
          DateTime.now(),
        ),
      ),
      QuickDateRange(
        label: 'Last 180 days',
        dateRange: DateRange(
          DateTime.now().subtract(const Duration(days: 180)),
          DateTime.now(),
        ),
      ),
    ];
  }
}
