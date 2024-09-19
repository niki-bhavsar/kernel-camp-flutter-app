import 'dart:async';

import 'package:dropdown_search/dropdown_search.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/entity/model/task.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/extension/buid_context_extension.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/state_view.dart';

import '../../../data/entity/model/time_card.dart';
import '../../../data/repository/timecard_repository.dart';
import '../../../util/keyboard_util.dart';
import 'addtimecard_bloc.dart';
import 'bloc/addtimecard_event.dart';
import 'bloc/addtimecard_state.dart';

class AddTimeCardPage extends StatelessWidget {
  final TimeCard? timeCard;
  const AddTimeCardPage({super.key, required this.timeCard});

  @override
  Widget build(BuildContext context) {
    final key = UniqueKey();
    return BlocProvider(
      create: (_) => AddTimeCardBloc(
        timeCardRepository: GetIt.instance.get<TimeCardRepository>(),
      )..add(FetchProjectsEvent()),
      child: ScaffoldBody(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            title: Text(timeCard != null
                ? 'timeTrackerJourney_editTimeCard_title'.tr()
                : 'timeTrackerJourney_addTimeCard_title'.tr()),
            centerTitle: false,
            forceMaterialTransparency: true,
          ),
          body: Builder(builder: (context) {
            var bloc = context.read<AddTimeCardBloc>();
            var sessionPref = GetIt.instance.get<SessionPref>();
            bloc.nameController.text = sessionPref.getUserName();
            if (timeCard != null) {
              bloc.descController.text = timeCard?.taskDescription ?? "";
              bloc.hoursController.text = timeCard?.taskHours.toString() ?? "";
              bloc.datePickerController.text =
                  IntlUtil.convertDateToSting(timeCard?.taskDate) ?? "";
              bloc.taskId = timeCard?.trackerTaskId;
              bloc.projectId = timeCard?.projectId;
            }

            return BlocConsumer<AddTimeCardBloc, AddTimeCardState>(
              listener: (context, state) {
                if (state is AddTimeCardResultState && state.isAddTimeCardEntry) {
                  context.showSnackBar(timeCard == null
                      ? 'timeTrackerJourney_addTimeCard_successMessage'.tr()
                      : 'timeTrackerJourney_ediTimeCard_successMessage'.tr());
                  Timer(const Duration(seconds: 1), () {
                    Navigator.of(context).pop();
                  });
                } else if (state is AddTimeCardErrorState && state.isAuthError) {
                  context.navigateAndReplace(AppRoute.login);
                } else if (state is AddTimeCardFetchProjectState) {
                  if (timeCard?.projectId != null) {
                    context
                        .read<AddTimeCardBloc>()
                        .add(FetchTaskEvent(projectId: timeCard?.projectId ?? ""));
                  }
                }
              },
              builder: (context, state) {
                if (state is AddTimeCardResultState || state is AddTimeCardFetchProjectState) {
                  return _AddTimeCardView(timeCard: timeCard, key: key);
                } else if (state is AddTimeCardErrorState) {
                  return StateView(
                    title: 'stateView_message'.tr(),
                    message: state.error,
                    action: 'tryAgain_button_title'.tr(),
                    onAction: () {
                      context.read<AddTimeCardBloc>().add(FetchProjectsEvent());
                    },
                  );
                }
                return ProgressView(
                  isLoading: state is AddTimeCardLoadingState,
                  child: const SizedBox(),
                );
              },
            );
          }),
        ),
      ),
    );
  }
}

class _AddTimeCardView extends StatefulWidget {
  final TimeCard? timeCard;
  const _AddTimeCardView({required this.timeCard, super.key});

  @override
  State<_AddTimeCardView> createState() => _AddTimeCardViewState();
}

class _AddTimeCardViewState extends State<_AddTimeCardView> {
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
                        keyboardType: TextInputType.number,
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
    } else if (double.parse(text ?? "") < 0 && double.parse(text ?? "") > 16) {
      return 'timeTrackerJourney_addTimeCard_validHourValidation'.tr();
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
