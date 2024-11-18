import 'package:dropdown_search/dropdown_search.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/entity/model/project.dart';
import '../../../../data/entity/model/task.dart';
import '../../../../data/entity/model/time_card.dart';
import '../../../../util/intl_util.dart';
import '../../../../util/keyboard_util.dart';
import '../../../../util/text_util.dart';
import '../addtimecard_bloc.dart';
import '../bloc/addtimecard_event.dart';

class AddTimeCardView extends StatefulWidget {
  final TimeCard? timeCard;

  const AddTimeCardView({required this.timeCard, super.key});

  @override
  State<AddTimeCardView> createState() => _AddTimeCardViewState();
}

class _AddTimeCardViewState extends State<AddTimeCardView> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddTimeCardBloc>();
    return Form(
      key: bloc.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            flex: 1,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: <Widget>[
                TextFormField(
                  controller: bloc.nameController,
                  decoration: InputDecoration(
                    labelText: 'timeTrackerJourney_addTimeCard_contactName'.tr(),
                  ),
                  onSaved: (String? value) {},
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  readOnly: true,
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: <Widget>[
                    Expanded(
                      flex: 1,
                      child: TextFormField(
                        controller: bloc.datePickerController,
                        decoration: InputDecoration(
                          labelText: 'timeTrackerJourney_addTimeCard_date'.tr(),
                        ),
                        onSaved: (String? value) {},
                        style: Theme.of(context).textTheme.titleMedium,
                        textInputAction: TextInputAction.next,
                        autovalidateMode: bloc.autoValidateMode,
                        validator: _dateValidator,
                        onTap: () {
                          openDatePicker(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: TextFormField(
                        controller: bloc.hoursController,
                        decoration: InputDecoration(
                          labelText: 'timeTrackerJourney_addTimeCard_hours'.tr(),
                        ),
                        onChanged: (String? value) {
                          bloc.hoursController.text = value ?? "";
                        },
                        style: Theme.of(context).textTheme.titleMedium,
                        textInputAction: TextInputAction.done,
                        keyboardType:
                            const TextInputType.numberWithOptions(decimal: true, signed: false),
                        autovalidateMode: bloc.autoValidateMode,
                        validator: _hoursValidator,
                      ),
                    )
                  ],
                ),
                // ),
                const SizedBox(
                  height: 20,
                ),
                DropdownSearch<Project>(
                  popupProps: PopupProps.dialog(
                      showSearchBox: true,
                      showSelectedItems: false,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                            hintText: 'timeTrackerJourney_addTimeCard_searchProjects'.tr(),
                            prefixIcon: const Icon(Icons.search)),
                        padding: const EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 0.0),
                        style: const TextStyle(
                          fontSize: 16,
                          letterSpacing: 0,
                          fontWeight: FontWeight.w600,
                        ),
                      )),
                  items: bloc.projects,
                  validator: (value) {
                    if (value == null) {
                      return 'timeTrackerJourney_addTimeCard_projectValidation'.tr();
                    }
                    return null;
                  },
                  autoValidateMode: bloc.autoValidateMode,
                  itemAsString: (Project project) => TextUtil.unescape(project.projectName ?? ""),
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    baseStyle: const TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w600,
                    ),
                    dropdownSearchDecoration: InputDecoration(
                      labelText: 'timeTrackerJourney_addTimeCard_projectName'.tr(),
                      labelStyle: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  onChanged: (Project? project) async {
                    bloc.selectedTask = null;
                    bloc.selectedProject = project;

                    context
                        .read<AddTimeCardBloc>()
                        .add(FetchTaskEvent(projectId: project!.projectId ?? ""));
                  },
                  selectedItem: bloc.selectedProject,
                ),
                const SizedBox(
                  height: 20,
                ),
                DropdownSearch<Task>(
                  autoValidateMode: bloc.autoValidateMode,
                  validator: (value) {
                    if (value == null) {
                      return 'timeTrackerJourney_addTimeCard_taskValidation'.tr();
                    }
                    return null;
                  },
                  popupProps: PopupProps.dialog(
                      showSearchBox: true,
                      showSelectedItems: false,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          hintText: 'timeTrackerJourney_addTimeCard_searchTask'.tr(),
                          prefixIcon: const Icon(Icons.search),
                        ),
                        padding: const EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 0.0),
                        style: const TextStyle(
                          fontSize: 16,
                          letterSpacing: 0,
                          fontWeight: FontWeight.w600,
                        ),
                      )),
                  itemAsString: (Task task) => TextUtil.unescape(task.taskTitle ?? ""),
                  items: bloc.tasks,
                  dropdownDecoratorProps: DropDownDecoratorProps(
                    baseStyle: const TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w600,
                    ),
                    dropdownSearchDecoration: InputDecoration(
                      labelText: 'timeTrackerJourney_addTimeCard_taskName'.tr(),
                      labelStyle: TextStyle(
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                  ),
                  onChanged: (Task? task) async {
                    bloc.selectedTask = task;
                  },
                  selectedItem: bloc.selectedTask,
                ),

                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: bloc.descController,
                  decoration: InputDecoration(
                    labelText: 'timeTrackerJourney_addTimeCard_description'.tr(),
                  ),
                  // onChanged: (String? value) {
                  //   bloc.descController.text = value ?? "";
                  // },
                  maxLines: 5,
                  minLines: 3,
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _descriptionValidator,
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: () {
                KeyboardUtil.hideKeyboard(context);
                if (widget.timeCard != null) {
                  context.read<AddTimeCardBloc>().add(AddTimeCardEntryEvent(
                      projectId: bloc.selectedProject?.projectId ?? "",
                      taskId: bloc.selectedTask?.taskId ?? "",
                      taskTitle: bloc.selectedTask?.taskTitle ?? "",
                      taskDesc: bloc.descController.text,
                      taskDate: bloc.datePickerController.text,
                      taskHours: bloc.hoursController.text,
                      timeTrackerId: widget.timeCard?.trackerTaskId ?? ""));
                } else {
                  context.read<AddTimeCardBloc>().add(AddTimeCardEntryEvent(
                      projectId: bloc.selectedProject?.projectId ?? "",
                      taskId: bloc.selectedTask?.taskId ?? "",
                      taskTitle: bloc.selectedTask?.taskTitle ?? "",
                      taskDesc: bloc.descController.text,
                      taskDate: bloc.datePickerController.text,
                      taskHours: bloc.hoursController.text));
                }
              },
              child: Text('filter_submit_button_title'.tr().toUpperCase()),
            ),
          ),
          const SizedBox(
            height: 24,
          ),
        ],
      ),
    );
  }

  void openDatePicker(BuildContext context) {
    var bloc = context.read<AddTimeCardBloc>();
    showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    ).then((pickedDate) {
      if (pickedDate == null) {
        return;
      }
      bloc.datePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
    });
  }

  String? _hoursValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'timeTrackerJourney_addTimeCard_hourValidation'.tr();
    } else {
      double? hours = double.tryParse(text ?? "");
      if (hours == null || hours < 0.15) {
        return 'timeTrackerJourney_addTimeCard_validHourValidation'.tr();
      }
    }
    return null;
  }

  String? _dateValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'timeTrackerJourney_addTimeCard_dateValidation'.tr();
    }
    return null;
  }

  String? _descriptionValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'timeTrackerJourney_addTimeCard_descriptionValidation'.tr();
    }
    return null;
  }
}
