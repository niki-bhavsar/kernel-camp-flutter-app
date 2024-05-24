import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/task.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:kernel_camp/screens/addtimecard_journey/addtimecard_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/screens/addtimecard_journey/bloc/addtimecard_event.dart';
import 'package:kernel_camp/screens/addtimecard_journey/bloc/addtimecard_state.dart';
import 'package:kernel_camp/widget/state_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';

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
        settingRepository: GetIt.instance.get<SettingRepository>(),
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
          if (state is AddTimeCardErrorState && state.isAuthError) {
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
}

class _AddTimeCardView extends StatefulWidget {
  const _AddTimeCardView();

  @override
  State<_AddTimeCardView> createState() => _AddTimeCardViewState();
}

class _AddTimeCardViewState extends State<_AddTimeCardView> {
  TextEditingController datePickerController = TextEditingController();
  TextEditingController nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddTimeCardBloc>();
    var sessionPref = GetIt.instance.get<SessionPref>();
    nameController.text = sessionPref.getUserName();

    return Form(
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
                        onTap: () {
                          openDatePicker(context);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: TextFormField(
                        decoration: const InputDecoration(
                          labelText: "Hours",
                        ),
                        onSaved: (String? value) {},
                        style: Theme.of(context).textTheme.titleMedium,
                        textInputAction: TextInputAction.next,
                        keyboardType: TextInputType.number,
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
                      // disabledItemFn: (String s) => s.startsWith('I'),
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
                  popupProps: const PopupProps.dialog(
                      showSearchBox: true,
                      showSelectedItems: false,
                      // disabledItemFn: (String s) => s.startsWith('I'),
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                            hintText: "Search Task No",
                            prefixIcon: Icon(Icons.search)),
                        style: TextStyle(
                          fontSize: 16,
                          letterSpacing: 0,
                          fontWeight: FontWeight.w600,
                        ),
                      )),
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
                  onSaved: (Task? value) {},
                ),

                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: "Description",
                  ),
                  onSaved: (String? value) {},
                  maxLines: 5,
                  minLines: 3,
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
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
              onPressed: () {},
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
}
