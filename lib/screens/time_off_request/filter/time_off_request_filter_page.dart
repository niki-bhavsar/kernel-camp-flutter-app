import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/time_off_request/filter/model/time_off_request_filter.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:searchfield/searchfield.dart';

class TimeOffRequestFilterPage {
  static Future show(BuildContext ctx, TimeOffRequestFilter filter) async {
    // Log analytics screen view
    AnalyticsScreen.timeOffRequestFilter.logScreenView();

    return showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      builder: (BuildContext context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          constraints: const BoxConstraints(maxHeight: 500),
          child: TimeTrackerFilterPageView(filter: filter),
        ),
      ),
    );
  }
}

class TimeTrackerFilterPageView extends StatefulWidget {
  final TimeOffRequestFilter filter;

  const TimeTrackerFilterPageView({
    super.key,
    required this.filter,
  });

  @override
  State<TimeTrackerFilterPageView> createState() => _TimeTrackerFilterPageViewState();
}

class _TimeTrackerFilterPageViewState extends State<TimeTrackerFilterPageView> {
  TextEditingController nameController = TextEditingController();
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();

  //
  late TimeOffRequestFilter _filter;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _filter = widget.filter.copy();
    nameController.text = _filter.contact?.fullName() ?? "";
    startDatePickerController.text = IntlUtil.convertDateToSting(_filter.startDate) ?? "";
    endDatePickerController.text = IntlUtil.convertDateToSting(_filter.endDate) ?? "";
  }

  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;
  final formKey = GlobalKey<FormState>();

  List<String> statusList = ['Approved', 'Cancelled', 'Declined', 'Pending'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'Time Off Request Filter',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ),
            const SizedBox(height: 24),
            SearchField<Contact>(
              hint: "Contact",
              searchInputDecoration: SearchInputDecoration(
                label: Text("Contact"),
                searchStyle: Theme.of(context).textTheme.titleMedium,
                suffixIcon: _filter.contact == null
                    ? null
                    : IconButton(
                        onPressed: () {
                          setState(() {
                            nameController.text = "";
                            _filter.contact = null;
                          });
                        },
                        icon: Icon(
                          Icons.highlight_remove_rounded,
                        ),
                      ),
              ),
              suggestionState: Suggestion.expand,
              maxSuggestionsInViewPort: 5,
              controller: nameController,
              selectedValue: _filter.contact == null
                  ? null
                  : SearchFieldListItem(
                      _filter.contact!.fullName(),
                    ),
              onSuggestionTap: (widget) {
                nameController.text = widget.item?.fullName() ?? "";
                _filter.contact = widget.item;
              },
              suggestions: context
                  .read<ContactRepository>()
                  .getCacheVadodaraOfficeContacts()
                  .map(
                    (contact) => SearchFieldListItem<Contact>(
                      contact.fullName(),
                      item: contact,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          contact.fullName(),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Flexible(
                  child: TextFormField(
                    controller: startDatePickerController,
                    decoration: InputDecoration(
                      labelText: 'Start Date',
                    ),
                    onSaved: (String? value) {},
                    style: Theme.of(context).textTheme.titleMedium,
                    textInputAction: TextInputAction.next,
                    onTap: () {
                      openDatePicker(context, true);
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Flexible(
                  child: TextFormField(
                    controller: endDatePickerController,
                    decoration: InputDecoration(
                      labelText: 'End Date',
                    ),
                    onSaved: (String? value) {},
                    style: Theme.of(context).textTheme.titleMedium,
                    textInputAction: TextInputAction.next,
                    // autovalidateMode: bloc.autoValidateMode,
                    validator: _endDateValidate,
                    onTap: () {
                      openDatePicker(context, false);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Leave Status',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.onSurfaceVariant,
                  ),
            ),
            Wrap(
              spacing: 10,
              alignment: WrapAlignment.start,
              children: List<Widget>.generate(
                statusList.length,
                (int index) {
                  return ChoiceChip(
                    checkmarkColor: Theme.of(context).colorScheme.onPrimary,
                    selectedColor: Theme.of(context).colorScheme.primary,
                    label: Text(
                      statusList[index],
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w400,
                            color: widget.filter.statusList.contains(statusList[index])
                                ? Theme.of(context).colorScheme.onPrimary
                                : Theme.of(context).colorScheme.primary,
                          ),
                    ),
                    selected: widget.filter.statusList.contains(statusList[index]),
                    onSelected: (bool selected) {
                      setState(() {
                        if (selected) {
                          widget.filter.statusList.add(statusList[index]);
                        } else {
                          widget.filter.statusList.remove(statusList[index]);
                        }
                      });
                    },
                  );
                },
              ).toList(),
            ),
            Divider(
              color: Theme.of(context).colorScheme.outline,
              thickness: 1,
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: () {
                      _filter.reset();
                      Navigator.pop(context, _filter);
                    },
                    child: Text(
                      'filter_reset_button_title'.tr().toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: FilledButton(
                    onPressed: () {
                      final isValidForm = formKey.currentState?.validate() ?? false;
                      if (isValidForm) {
                        Navigator.pop(context, _filter);
                      } else {
                        setState(() {
                          autoValidateMode = AutovalidateMode.always;
                        });
                      }
                    },
                    child: Text(
                      'filter_submit_button_title'.tr().toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).colorScheme.surface,
                          ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16)
          ],
        ),
      ),
    );
  }

  void openDatePicker(BuildContext context, bool isStartDate) {
    showDatePicker(
      context: context,
      firstDate: DateTime(2023),
      lastDate: DateTime.now().addDays(180),
      initialDate: DateTime.now(),
    ).then((pickedDate) {
      if (pickedDate == null) {
        return;
      }
      if (isStartDate) {
        _filter.startDate = pickedDate;
        startDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      } else {
        _filter.endDate = pickedDate;
        endDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      }
    });
  }

  String? _endDateValidate(String? text) {
    final startDate = _filter.startDate;
    final endDate = _filter.endDate;

    if (startDate.compareTo(endDate) > 0) {
      return 'timeOffJourney_addTimeOffScreen_dateValidation'.tr();
    }
    return null;
  }
}
