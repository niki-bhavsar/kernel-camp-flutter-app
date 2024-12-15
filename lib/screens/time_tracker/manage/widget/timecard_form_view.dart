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
import '../bloc/manage_timecard_event.dart';
import '../manage_timecard_bloc.dart';

class TimeCardFormView extends StatefulWidget {
  final TimeCard? timeCard;
  final bool readOnly;

  const TimeCardFormView({
    required this.timeCard,
    required this.readOnly,
    super.key,
  });

  @override
  State<TimeCardFormView> createState() => _TimeCardFormViewState();
}

class _TimeCardFormViewState extends State<TimeCardFormView> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<ManageTimeCardBloc>();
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
                  enabled: !widget.readOnly,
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
                        enabled: !widget.readOnly,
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
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                          signed: false,
                        ),
                        autovalidateMode: bloc.autoValidateMode,
                        validator: _hoursValidator,
                        enabled: !widget.readOnly,
                      ),
                    )
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                DropdownSearch<Project>(
                  //key: UniqueKey(),
                  enabled: !widget.readOnly,
                  validator: (value) {
                    if (value == null) {
                      return 'timeTrackerJourney_addTimeCard_projectValidation'.tr();
                    }
                    return null;
                  },
                  autoValidateMode: bloc.autoValidateMode,
                  compareFn: (item1, item2) => item1.projectId == item2.projectId,
                  items: (f, cs) => bloc.projects,
                  itemAsString: (Project project) => TextUtil.unescape(project.projectName ?? ""),
                  decoratorProps: DropDownDecoratorProps(
                    decoration: InputDecoration(
                      labelText: 'timeTrackerJourney_addTimeCard_projectName'.tr(),
                    ),
                  ),
                  dropdownBuilder: (context, selectedItem) {
                    return Text(
                      TextUtil.unescape(selectedItem?.projectName ?? ""),
                      maxLines: 1,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    );
                  },
                  popupProps: PopupProps.dialog(
                    showSearchBox: true,
                    showSelectedItems: false,
                    searchFieldProps: TextFieldProps(
                      decoration: InputDecoration(
                        hintText: 'timeTrackerJourney_addTimeCard_searchProjects'.tr(),
                        prefixIcon: const Icon(Icons.search),
                      ),
                      padding: const EdgeInsets.fromLTRB(16.0, 30.0, 16.0, 0.0),
                      style: const TextStyle(
                        fontSize: 16,
                        letterSpacing: 0,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  onChanged: (Project? project) async {
                    bloc.selectedTask = null;
                    bloc.selectedProject = project;
                    context
                        .read<ManageTimeCardBloc>()
                        .add(FetchTaskEvent(projectId: project?.projectId ?? ""));
                  },
                  selectedItem: bloc.selectedProject,
                ),
                const SizedBox(
                  height: 20,
                ),
                DropdownSearch<Task>(
                  enabled: !widget.readOnly,
                  autoValidateMode: bloc.autoValidateMode,
                  validator: (value) {
                    if (value == null) {
                      return 'timeTrackerJourney_addTimeCard_taskValidation'.tr();
                    }
                    return null;
                  },
                  compareFn: (item1, item2) => item1.taskId == item2.taskId,
                  itemAsString: (Task task) => TextUtil.unescape(task.taskTitle ?? ""),
                  items: (f, cs) => bloc.tasks,
                  decoratorProps: DropDownDecoratorProps(
                    decoration: InputDecoration(
                      labelText: 'timeTrackerJourney_addTimeCard_taskName'.tr(),
                    ),
                  ),
                  dropdownBuilder: (context, selectedItem) {
                    return Text(
                      TextUtil.unescape(selectedItem?.taskTitle ?? ""),
                      maxLines: 1,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    );
                  },
                  popupProps: PopupProps.dialog(
                    showSearchBox: true,
                    showSelectedItems: true,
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
                  enabled: !widget.readOnly,
                  controller: bloc.descController,
                  decoration: InputDecoration(
                    labelText: 'timeTrackerJourney_addTimeCard_description'.tr(),
                  ),
                  maxLines: 7,
                  minLines: 2,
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
          if (!widget.readOnly)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              child: FilledButton(
                onPressed: () {
                  KeyboardUtil.hideKeyboard(context);
                  context.read<ManageTimeCardBloc>().add(
                        AddOrUpdateTimeCardEntryEvent(
                          projectId: bloc.selectedProject?.projectId ?? "",
                          taskId: bloc.selectedTask?.taskId ?? "",
                          taskTitle: bloc.selectedTask?.taskTitle ?? "",
                          taskDesc: bloc.descController.text,
                          taskDate: bloc.datePickerController.text,
                          taskHours: bloc.hoursController.text,
                          timeTrackerId: widget.timeCard?.taskId,
                        ),
                      );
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
    var bloc = context.read<ManageTimeCardBloc>();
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
