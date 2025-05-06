import 'package:flutter/material.dart';

class YearDropdown extends StatefulWidget {
  // Optional parameters to customize the year range and initial selection
  final int? initialYear;
  final int? firstYear;
  final int? lastYear;
  final ValueChanged<int?>? onChanged; // Callback when year changes
  final String? hintText; // Text shown when no year is selected

  const YearDropdown({
    super.key,
    this.initialYear,
    this.firstYear,
    this.lastYear,
    this.onChanged,
    this.hintText,
  });

  @override
  State<YearDropdown> createState() => _YearDropdownState();
}

class _YearDropdownState extends State<YearDropdown> {
  late List<int> _yearList;
  int? _selectedYear;

  @override
  void initState() {
    super.initState();

    // Determine the year range
    final int currentYear = DateTime.now().year; // Use 2025 based on context
    // Use provided years or default to a range around the current year
    final int firstYear = widget.firstYear ?? currentYear - 100; // Default: 100 years back
    final int lastYear = widget.lastYear ?? currentYear + 5; // Default: 5 years forward

    // Ensure valid range
    assert(firstYear <= lastYear, 'firstYear must be less than or equal to lastYear');

    // Generate the list of years in descending order (most recent first)
    _yearList = List.generate(lastYear - firstYear + 1, (index) => lastYear - index);

    // Determine the initial selected year
    // Use provided initialYear or default to currentYear
    int yearToSelect = widget.initialYear ?? currentYear;

    // Ensure the yearToSelect is within the generated range
    if (_yearList.contains(yearToSelect)) {
      _selectedYear = yearToSelect;
    } else if (_yearList.isNotEmpty) {
      // Fallback: Select the most recent year in the list if initial/current is out of range
      _selectedYear = _yearList.first;
      // Or you could select the closest valid year, or null if preferred
      // _selectedYear = null;
    } else {
      _selectedYear = null; // No years in the list
    }

    // If an external onChanged callback is provided, notify it of the initial value
    // Use addPostFrameCallback to ensure the parent widget has finished building
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.onChanged != null) {
        widget.onChanged!(_selectedYear);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 240,
      child: DropdownButtonFormField<int>(
        isExpanded: false,
        decoration: InputDecoration(
          labelText: "Year",
        ),
        value: _selectedYear, // The currently selected year (pre-filled)
        hint: widget.hintText != null ? Text(widget.hintText!) : null, // Optional hint
        icon: const Icon(Icons.arrow_drop_down), // Standard dropdown icon
        items: _yearList.map<DropdownMenuItem<int>>((int year) {
          return DropdownMenuItem<int>(
            value: year,
            child: Text(year.toString()), // Display the year as text
          );
        }).toList(),
        onChanged: (int? newValue) {
          if (newValue != null) {
            setState(() {
              _selectedYear = newValue; // Update the state
            });
            // Call the callback function provided by the parent widget
            if (widget.onChanged != null) {
              widget.onChanged!(newValue);
            }
          }
        },
      ),
    );
  }
}
