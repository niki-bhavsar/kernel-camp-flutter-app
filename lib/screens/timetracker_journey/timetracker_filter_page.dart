import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/screens/timetracker_journey/bloc/timetracker_event.dart';
import 'package:kernel_camp/screens/timetracker_journey/bloc/timetracker_state.dart';
import 'package:kernel_camp/screens/timetracker_journey/timetracker_bloc.dart';
import 'package:kernel_camp/theme/colors.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

class TimetrackerFilterPage extends StatefulWidget {
  final Map<String, String> filter;

  const TimetrackerFilterPage({
    super.key,
    required this.filter,
  });

  @override
  State<TimetrackerFilterPage> createState() => _TimetrackerFilterPageState();
}

class _TimetrackerFilterPageState extends State<TimetrackerFilterPage> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => TimetrackerBloc(
        settingRepository: GetIt.instance.get<SettingRepository>(),
      )..add(TimetrackerFetchProjectsEvent()),
      child: BlocConsumer<TimetrackerBloc, TimetrackerState>(
        listener: (context, state) {
          if (state is TimetrackerErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is TimetrackerResultState) {
            return TimetrackerFilterPageView(
              filter: widget.filter,
            );
          } else if (state is TimetrackerErrorState) {
            return StateView(
              title: "Something went wrong!",
              message: state.error,
            );
          }
          return Center(
            child: ProgressView(
              isLoading: state is TimetrackerLoadingState,
              child: const SizedBox(),
            ),
          );
        },
      ),
    );
  }
}

class TimetrackerFilterPageView extends StatefulWidget {
  final Map<String, String> filter;

  const TimetrackerFilterPageView({
    super.key,
    required this.filter,
  });

  @override
  State<TimetrackerFilterPageView> createState() =>
      _TimetrackerFilterPageViewState();
}

class _TimetrackerFilterPageViewState extends State<TimetrackerFilterPageView> {
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();

  @override
  Widget build(BuildContext context) {
    var sessionPref = GetIt.instance.get<SessionPref>();
    var bloc = context.read<TimetrackerBloc>();
    bloc.selectedProject = null;
    nameController.text = sessionPref.getUserName();
    startDatePickerController.text = widget.filter["start_date"] ?? "";
    endDatePickerController.text = widget.filter["end_date"] ?? "";
    Project? filterSelectedProject;
    filterSelectedProject = null;
    if (widget.filter.containsKey("project_id")) {
      filterSelectedProject = bloc.projects.firstWhere(
          (project) => project.projectId == widget.filter["project_id"]);
      bloc.selectedProject = filterSelectedProject;
    }

    return Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            alignment: Alignment.topLeft,
            padding: const EdgeInsets.all(20),
            child: Text('Filters',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600, color: appCustomGreenColor)),
          ),
          Padding(
            // alignment: Alignment.topLeft,
            padding: const EdgeInsets.only(left: 20, right: 20),
            child: TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Contact Name",
              ),
              style: Theme.of(context).textTheme.titleMedium,
              textInputAction: TextInputAction.done,
              readOnly: true,
            ),
          ),
          Padding(
              // alignment: Alignment.topLeft,
              padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
              child: Row(
                children: <Widget>[
                  Expanded(
                    flex: 1,
                    child: TextFormField(
                      controller: startDatePickerController,
                      decoration: const InputDecoration(
                        labelText: "Start Date",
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
                      decoration: const InputDecoration(
                        labelText: "End Date",
                      ),
                      onSaved: (String? value) {},
                      style: Theme.of(context).textTheme.titleMedium,
                      textInputAction: TextInputAction.next,
                      onTap: () {
                        openDatePicker(context, false);
                      },
                    ),
                  )
                ],
              )),
          Padding(
              padding: const EdgeInsets.only(
                  left: 20, right: 20, top: 20, bottom: 30),
              child: DropdownSearch<Project>(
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
                      )),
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
                    bloc.selectedProject = project;
                  },
                  selectedItem: filterSelectedProject)),
          const Padding(
            // alignment: Alignment.topLeft,
            padding: EdgeInsets.only(left: 20, right: 20),
            child: Divider(
              color: appCustomLightGray,
              thickness: 1,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                      style: OutlinedButton.styleFrom(
                        shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.all(Radius.circular(8))),
                      ),
                      onPressed: () {
                        widget.filter.clear();
                        startDatePickerController.text = "";
                        endDatePickerController.text = "";
                        filterSelectedProject = null;
                        bloc.selectedProject = null;
                      },
                      child: Text('RESET',
                          style: Theme.of(context)
                              .textTheme
                              .titleSmall
                              ?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: appCustomGreenColor))),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: appCustomGreenColor,
                      shape: const RoundedRectangleBorder(
                          borderRadius: BorderRadius.all(Radius.circular(8))),
                    ),
                    onPressed: () {
                      if (startDatePickerController.text.isNotEmpty) {
                        widget.filter["start_date"] =
                            startDatePickerController.text;
                      }
                      if (endDatePickerController.text.isNotEmpty) {
                        widget.filter["end_date"] =
                            endDatePickerController.text;
                      }
                      if (bloc.selectedProject != null) {
                        widget.filter["project_id"] =
                            bloc.selectedProject?.projectId ?? "";
                        widget.filter["project_name"] =
                            bloc.selectedProject?.projectName ?? "";
                      }
                      if (startDate.compareTo(endDate) > 0) {
                        showAlert(context);
                        return;
                      }
                      Navigator.pop(
                        context,
                        widget.filter,
                      );
                    },
                    child: Text('SUBMIT',
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: appCustomWhiteColor)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16)
        ]);
  }

  void showAlert(BuildContext context) {
    SnackBar snackBar = const SnackBar(
      content: Text('End date cannot be before the start date.'),
    );
    ScaffoldMessenger.of(context).showSnackBar(snackBar);
  }

  void openDatePicker(BuildContext context, bool isStartDate) {
    showDatePicker(
      context: context,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    ).then((pickedDate) {
      if (pickedDate == null) {
        return;
      }
      if (isStartDate) {
        startDate = pickedDate;
        startDatePickerController.text =
            IntlUtil.convertDateToSting(pickedDate) ?? "";
      } else {
        endDate = pickedDate;
        endDatePickerController.text =
            IntlUtil.convertDateToSting(pickedDate) ?? "";
      }
    });
  }
}
