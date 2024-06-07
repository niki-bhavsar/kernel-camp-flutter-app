import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/task.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:kernel_camp/screens/addtimecard_journey/addtimecard_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/screens/addtimecard_journey/bloc/addtimecard_event.dart';
import 'package:kernel_camp/screens/addtimecard_journey/bloc/addtimecard_state.dart';
import 'package:kernel_camp/widget/state_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';

import '../../data/repository/timecard_repository.dart';
import '../../util/keyboard_util.dart';

class AddTimeCardPage extends StatefulWidget {
  const AddTimeCardPage({super.key});

  @override
  State<AddTimeCardPage> createState() => _AddTimeCardPageState();
}

class _AddTimeCardPageState extends State<AddTimeCardPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddTimeCardBloc(
        timeCardRepository: GetIt.instance.get<TimeCardRepository>(),
      )..add(FetchProjectsEvent()),
      child: _AddTimeCardScaffold(),
    );
  }
}

class _AddTimeCardScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add Time Card'),
        centerTitle: false,
      ),
      body: BlocConsumer<AddTimeCardBloc, AddTimeCardState>(
        listener: (context, state) {
          if (state is AddTimeCardResultState && state.isAddTimeCardEntry) {
            showAlert(context, "Timecard successfully added");
            Timer(const Duration(seconds: 1), () {
              Navigator.of(context).pop();
            });

          } else if (state is AddTimeCardErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is AddTimeCardResultState) {
            return const _AddTimeCardView();
          } else if (state is AddTimeCardErrorState) {
            return StateView(
              title: "Something went wrong!",
              message: state.error,
            );
          }
          return ProgressView(
            isLoading: state is AddTimeCardLoadingState,
            child: const SizedBox(),
          );
        },
      ),
    );
  }
  void showAlert(BuildContext context, String message) {
    SnackBar snackBar =  SnackBar(
      content: Text(message),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }
}

class _AddTimeCardView extends StatefulWidget {
  const _AddTimeCardView();

  @override
  State<_AddTimeCardView> createState() => _AddTimeCardViewState();
}

class _AddTimeCardViewState extends State<_AddTimeCardView> {
  TextEditingController datePickerController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController descController = TextEditingController();
  TextEditingController hoursController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddTimeCardBloc>();
    var sessionPref = GetIt.instance.get<SessionPref>();
    nameController.text = sessionPref.getUserName();
    datePickerController.text = bloc.taskDate;
    hoursController.text = bloc.taskHour;
    descController.text = bloc.taskDesc;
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
                  controller:  nameController,
                  decoration: const InputDecoration(
                    labelText: "Contact Name",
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
                        controller: datePickerController,
                        decoration: const InputDecoration(
                          labelText: "Date",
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
                        controller: hoursController,
                        decoration: const InputDecoration(
                          labelText: "Hours",
                        ),
                        onChanged: (String? value){
                          bloc.taskHour = value ?? "";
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
                  popupProps: const PopupProps.dialog(
                      showSearchBox: true,
                      showSelectedItems: false,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                            hintText: "Search Projects",
                            prefixIcon: Icon(Icons.search)),
                        style: TextStyle(
                          fontSize: 16,
                          letterSpacing: 0,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                  ),
                  items: bloc.projects,
                  validator: (value) {
                    if(value == null){
                      return "Please select project name";
                    }
                    return null;
                  },
                  autoValidateMode:  bloc.autoValidateMode,
                  itemAsString: (Project project) => project.projectName ?? "",
                  dropdownDecoratorProps: const DropDownDecoratorProps(
                    baseStyle: TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w600,
                    ),
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Project Name",
                      labelStyle: TextStyle(
                        color: appCustomGreenColor,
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
                  autoValidateMode:  bloc.autoValidateMode,
                  validator: (value) {
                    if(value == null){
                      return "Please select task name";
                    }
                    return null;
                  },
                  popupProps: const PopupProps.dialog(
                      showSearchBox: true,
                      showSelectedItems: false,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                            hintText: "Search Task No",
                            prefixIcon: Icon(Icons.search)),
                        style: TextStyle(
                          fontSize: 16,
                          letterSpacing: 0,
                          fontWeight: FontWeight.w600,
                        ),
                      )
                  ),
                  itemAsString: (Task task) => task.taskTitle ?? "",
                  items: bloc.tasks,
                  dropdownDecoratorProps: const DropDownDecoratorProps(
                    baseStyle: TextStyle(
                      fontSize: 16,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w600,
                    ),
                    dropdownSearchDecoration: InputDecoration(
                      labelText: "Task Name",
                      labelStyle: TextStyle(
                        color: appCustomGreenColor,
                      ),
                    ),
                  ),
                  onChanged: (Task? task) async {
                    bloc.selectedTask = task;
                  },
                  selectedItem: null,
                ),

                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: descController,
                  decoration: const InputDecoration(
                    labelText: "Description",
                  ),
                  onChanged: (String? value){
                    bloc.taskDesc = value ?? "";
                  },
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

                context.read<AddTimeCardBloc>().add(AddTimeCardEntryEvent(
                    projectId: bloc.selectedProject?.projectId ?? "",
                    taskId: bloc.selectedTask?.taskId ?? "",
                    taskTitle: bloc.selectedTask?.taskTitle ?? "",
                    taskDesc: descController.text,
                    taskDate: datePickerController.text,
                    taskHours: hoursController.text

                )
                );
              },
              child: const Text("SUBMIT"),
            ),
          ),
          const SizedBox(
            height: 24,
          ),
        ],
      ),
    );
  }

  void openDatePicker(BuildContext context){
    var bloc = context.read<AddTimeCardBloc>();
    showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    ).then((pickedDate){
      if (pickedDate == null) {
        return;
      }
      datePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      bloc.taskDate = datePickerController.text;
    });
  }

  String? _hoursValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Please enter hours";
    } else if(int.parse(text ?? "") <0 && int.parse(text ?? "") > 16){
      return "Please enter valid hours";
    }
    return null;
  }
  String? _dateValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Please select date";
    }
    return null;
  }
  String? _descriptionValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return "Please enter task description";
    }
    return null;
  }


}
