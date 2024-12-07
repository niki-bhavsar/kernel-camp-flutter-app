import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../../../../util/intl_util.dart';

class ReportsDatesWidget extends StatelessWidget {
  final TextEditingController startDatePickerController;
  final TextEditingController endDatePickerController;
  final void Function(DateTime, DateTime) onDateChanged;

  const ReportsDatesWidget(
      {super.key,
      required this.startDatePickerController,
      required this.endDatePickerController,
      required this.onDateChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      children: <Widget>[
        Expanded(
          flex: 1,
          child: TextFormField(
            controller: startDatePickerController,
            decoration: InputDecoration(
              labelText: 'timeTrackerJourney_Filter_startDate'.tr(),
            ),
            onSaved: (String? value) {},
            style: Theme.of(context).textTheme.titleMedium,
            textInputAction: TextInputAction.next,
            onTap: () {
              openDatePicker(context, true);
            },
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 1,
          child: TextFormField(
            controller: endDatePickerController,
            decoration: InputDecoration(
              labelText: 'timeTrackerJourney_Filter_endDate'.tr(),
            ),
            onSaved: (String? value) {},
            style: Theme.of(context).textTheme.titleMedium,
            textInputAction: TextInputAction.next,
            onTap: () {
              openDatePicker(context, false);
            },
          ),
        ),
        if (kIsWeb || Platform.isMacOS) Spacer(),
        if (kIsWeb || Platform.isMacOS) Spacer(),
        if (kIsWeb || Platform.isMacOS) Spacer(),
      ],
    );
  }

  void openDatePicker(BuildContext context, bool isStartDate) {
    showDatePicker(
      context: context,
      firstDate: DateTime(2023),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    ).then((pickedDate) {
      if (pickedDate == null) {
        return;
      }

      DateTime startDate =
          IntlUtil.parseWorkAnniversary(startDatePickerController.text) ?? DateTime.now();
      DateTime endDate =
          IntlUtil.parseWorkAnniversary(endDatePickerController.text) ?? DateTime.now();

      if (isStartDate) {
        startDate = pickedDate;
        startDatePickerController.text = IntlUtil.formatTimeReport(pickedDate) ?? "";
        if (endDatePickerController.text.isNotEmpty) {
          if (startDate.compareTo(endDate) > 0) {
            if (context.mounted) {
              showAlertDialog(context, 'reportJourney_deepDiveReport_dateValidation'.tr());
              return;
            }
          }
          onDateChanged(pickedDate,
              IntlUtil.parseWorkAnniversary(endDatePickerController.text) ?? DateTime.now());
        } else {
          if (context.mounted) {
            showAlertDialog(context, 'reportJourney_deepDiveReport_endDateValidation'.tr());
          }
        }
      } else {
        endDate = pickedDate;
        endDatePickerController.text = IntlUtil.formatTimeReport(pickedDate) ?? "";
        if (startDatePickerController.text.isNotEmpty) {
          if (startDate.compareTo(endDate) > 0) {
            if (context.mounted) {
              showAlertDialog(context, 'reportJourney_deepDiveReport_dateValidation'.tr());
              return;
            }
          }
          onDateChanged(
              IntlUtil.parseWorkAnniversary(startDatePickerController.text) ?? DateTime.now(),
              pickedDate);
        } else {
          if (context.mounted) {
            showAlertDialog(context, 'reportJourney_deepDiveReport_startDateValidation'.tr());
          }
        }
      }
    });
  }

  showAlertDialog(BuildContext context, String message) {
    Widget okButton = TextButton(
      child: Text('action_ok'.tr()),
      onPressed: () {
        Navigator.pop(context);
      },
    );
    AlertDialog alert = AlertDialog(
      title: Text('app_name'.tr()),
      content: Text(message),
      actions: [
        okButton,
      ],
    );
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
