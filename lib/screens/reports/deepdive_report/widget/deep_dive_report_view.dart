import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/reports/deepdive_report/widget/deep_dive_report_table.dart';
import '../../../../data/entity/model/active_project_timesheet.dart';
import '../../../../util/intl_util.dart';
import '../bloc/deep_dive_report_event.dart';
import '../deep_dive_report_bloc.dart';

class DeepDiveReportView extends StatefulWidget {
  final List<ActiveProjectTimeSheet> activeProjectTimeSheet;

  const DeepDiveReportView(this.activeProjectTimeSheet, {super.key});

  @override
  State<DeepDiveReportView> createState() => _DeepDiveReportViewState();
}

class _DeepDiveReportViewState extends State<DeepDiveReportView> {

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<DeepDiveReportBloc>();
    return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisSize: MainAxisSize.max,
              children: <Widget>[

                Expanded(
                  flex: 1,
                  child:
                  TextFormField(
                    controller: bloc.startDatePickerController,
                    decoration: InputDecoration(
                      labelText: 'timeTrackerJourney_Filter_startDate'.tr(),
                    ),
                    onSaved: (String? value) {},
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleMedium,
                    textInputAction: TextInputAction.next,
                    onTap: () {
                      openDatePicker(context, true);
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child:
                  TextFormField(
                    controller: bloc.endDatePickerController,
                    decoration: InputDecoration(
                      labelText: 'timeTrackerJourney_Filter_endDate'.tr(),
                    ),
                    onSaved: (String? value) {},
                    style: Theme
                        .of(context)
                        .textTheme
                        .titleMedium,
                    textInputAction: TextInputAction.next,
                    onTap: () {
                      openDatePicker(context, false);
                    },
                  ),
                ),
                if (kIsWeb || Platform.isMacOS)
                  Spacer(),
                if (kIsWeb || Platform.isMacOS)
                  Spacer(),
                if (kIsWeb || Platform.isMacOS)
                  Spacer(),
              ],
            ),
            const SizedBox(height: 16),
            Flexible(child:
            SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: FittedBox(fit: BoxFit.fill,
                        child: DeepDiveReportTableview(
                            widget.activeProjectTimeSheet)
                    )
                )
            )
            )

          ],
        )
    );
  }

  void openDatePicker(BuildContext context, bool isStartDate) {
    var bloc = context.read<DeepDiveReportBloc>();
    showDatePicker(
      context: context,
      firstDate: DateTime(2023),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    ).then((pickedDate) {
      if (pickedDate == null) {
        return;
      }

      if (isStartDate) {
        bloc.startDate = pickedDate;
        bloc.startDatePickerController.text =
            IntlUtil.formatTimeReport(pickedDate) ?? "";
        if (bloc.endDatePickerController.text.isNotEmpty) {
          if (bloc.startDate.compareTo(bloc.endDate) > 0) {
            if (context.mounted) {
              showAlertDialog(
                  context, 'reportJourney_deepDiveReport_dateValidation'.tr());
              return;
            }
          }
          bloc.add(DeepDiveReportFetchEvent(
              startDate: pickedDate,
              endDate: IntlUtil.parseWorkAnniversary(
                  bloc.endDatePickerController.text) ?? DateTime.now()
          ));
        } else {
          if (context.mounted) {
            showAlertDialog(
                context, 'reportJourney_deepDiveReport_endDateValidation'.tr());
          }
        }
      } else {
        bloc.endDate = pickedDate;
        bloc.endDatePickerController.text =
            IntlUtil.formatTimeReport(pickedDate) ?? "";
        if (bloc.startDatePickerController.text.isNotEmpty) {
          if (bloc.startDate.compareTo(bloc.endDate) > 0) {
            if (context.mounted) {
              showAlertDialog(
                  context, 'reportJourney_deepDiveReport_dateValidation'.tr());
              return;
            }
          }
          bloc.add(DeepDiveReportFetchEvent(
              startDate: IntlUtil.parseWorkAnniversary(
                  bloc.startDatePickerController.text) ?? DateTime.now(),
              endDate: pickedDate
          ));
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
