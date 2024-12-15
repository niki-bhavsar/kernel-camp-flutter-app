import 'package:dropdown_search/dropdown_search.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/screens/time_off_tracker/add/model/leave_type.dart';
import 'package:kernel_camp/util/text_util.dart';

import '../../../../data/entity/model/manager.dart';
import '../../../../util/intl_util.dart';
import '../addtimeoff_bloc.dart';

class AddTimeOffFormView extends StatefulWidget {
  final List<Manager> managerArray;

  const AddTimeOffFormView({super.key, required this.managerArray});

  @override
  State<AddTimeOffFormView> createState() => _AddTimeOffFormViewState();
}

class _AddTimeOffFormViewState extends State<AddTimeOffFormView> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddTimeOffBloc>();
    return Form(
      key: bloc.formKey,
      child: Column(
        children: [
          Row(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: TextFormField(
                  controller: bloc.startDatePickerController,
                  decoration: const InputDecoration(
                    labelText: "From Date",
                  ),
                  onSaved: (String? value) {},
                  style: Theme.of(context).textTheme.titleMedium,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _startDateValidator,
                  onTap: () {
                    openDatePicker(context, true, bloc);
                  },
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 1,
                child: TextFormField(
                  controller: bloc.endDatePickerController,
                  decoration: const InputDecoration(
                    labelText: "End Date",
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _endDateValidator,
                  onTap: () {
                    openDatePicker(context, false, bloc);
                  },
                ),
              )
            ],
          ),
          const SizedBox(height: 24),
          TextFormField(
            controller: bloc.descController,
            decoration: const InputDecoration(
              labelText: "Description",
            ),
            maxLines: 3,
            minLines: 2,
            style: Theme.of(context).textTheme.titleMedium,
            textInputAction: TextInputAction.done,
            autovalidateMode: bloc.autoValidateMode,
            validator: _descriptionValidator,
          ),
          if (!(widget.managerArray.isEmpty && context.read<SessionPref>().isAdmin()))
            const SizedBox(height: 24),
          if (!(widget.managerArray.isEmpty && context.read<SessionPref>().isAdmin()))
            DropdownSearch<Manager>(
              popupProps: const PopupProps.dialog(
                showSearchBox: true,
                showSelectedItems: true,
                searchFieldProps: TextFieldProps(
                  decoration: InputDecoration(
                    hintText: "Search TL/HOD",
                    prefixIcon: Icon(Icons.search),
                  ),
                  padding: EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 0.0),
                  style: TextStyle(
                    fontSize: 16,
                    letterSpacing: 0,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              validator: (value) {
                if (widget.managerArray.isNotEmpty && value == null) {
                  return "Please select TL/HOD";
                }
                return null;
              },
              autoValidateMode: bloc.autoValidateMode,
              compareFn: (item1, item2) => item1.userId == item2.userId,
              items: (f, cs) => widget.managerArray,
              itemAsString: (Manager manager) => manager.userName ?? "",
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                  labelText: "Select TL/HOD",
                ),
              ),
              dropdownBuilder: (context, selectedItem) {
                return Text(
                  TextUtil.unescape(selectedItem?.userName ?? ""),
                  maxLines: 1,
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                );
              },
              onChanged: (Manager? manager) async {
                bloc.selectedManager = manager;
              },
              selectedItem: null,
            ),
          const SizedBox(height: 24),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'timeOffJourney_addTimeOffScreen_leaveType'.tr(),
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ),
          Row(
            children: [
              Radio<LeaveType>(
                value: LeaveType.fullDay,
                groupValue: bloc.leaveType,
                onChanged: (LeaveType? value) {
                  if (value == null) return;
                  setState(() {
                    bloc.leaveType = value;
                  });
                },
              ),
              Text('timeOffJourney_addTimeOffScreen_fullDay'.tr()),
              SizedBox(width: 24),
              Radio<LeaveType>(
                value: LeaveType.halfDay,
                groupValue: bloc.leaveType,
                onChanged: (LeaveType? value) {
                  if (value == null) return;
                  setState(() {
                    bloc.leaveType = value;
                  });
                },
              ),
              Text('timeOffJourney_addTimeOffScreen_halfDay'.tr())
            ],
          ),
        ],
      ),
    );
  }

  void openDatePicker(BuildContext context, bool isStartDate, AddTimeOffBloc bloc) {
    DateTime initialDate;
    if (isStartDate) {
      initialDate = bloc.startDate ?? (bloc.endDate ?? DateTime.now());
    } else {
      initialDate = bloc.endDate ?? (bloc.startDate ?? DateTime.now());
    }

    showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      initialDate: initialDate,
      lastDate: DateTime(DateTime.now().year + 2),
    ).then((pickedDate) {
      if (pickedDate == null) {
        return;
      }
      if (isStartDate) {
        bloc.startDate = pickedDate;
        bloc.startDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      } else {
        bloc.endDate = pickedDate;
        bloc.endDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      }
    });
  }

  String? _startDateValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Select from date";
    }
    return null;
  }

  String? _endDateValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Select end date";
    }
    return null;
  }

  String? _descriptionValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Enter task description";
    }
    return null;
  }
}
