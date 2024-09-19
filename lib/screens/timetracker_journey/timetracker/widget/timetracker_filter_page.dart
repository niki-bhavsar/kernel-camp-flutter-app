import 'package:dropdown_search/dropdown_search.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

import '../../../../data/repository/timecard_repository.dart';
import '../bloc/timetracker_event.dart';
import '../bloc/timetracker_state.dart';
import '../timetracker_bloc.dart';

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
        timeCardRepository: GetIt.instance.get<TimeCardRepository>(),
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
              title: 'stateView_message'.tr(),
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
  State<TimetrackerFilterPageView> createState() => _TimetrackerFilterPageViewState();
}

class _TimetrackerFilterPageViewState extends State<TimetrackerFilterPageView> {
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  DateTime startDate = DateTime.now();
  DateTime endDate = DateTime.now();

  @override
  void didChangeDependencies() {
    var sessionPref = GetIt.instance.get<SessionPref>();
    var bloc = context.read<TimetrackerBloc>();
    bloc.selectedProject = null;
    nameController.text = sessionPref.getUserName();
    startDatePickerController.text = widget.filter["start_date"] ?? "";
    endDatePickerController.text = widget.filter["end_date"] ?? "";
    if (widget.filter.containsKey("project_id")) {
      bloc.selectedProject =
          bloc.projects.firstWhere((project) => project.projectId == widget.filter["project_id"]);
    }
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<TimetrackerBloc>();
    return Form(
        key: bloc.formKey,
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                alignment: Alignment.topLeft,
                padding: const EdgeInsets.all(20),
                child: Text('timeTrackerJourney_Filter_title'.tr(),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600, color: Theme.of(context).colorScheme.primary)),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: TextFormField(
                  controller: nameController,
                  decoration: InputDecoration(
                    labelText: 'timeTrackerJourney_addTimeCard_contactName'.tr(),
                  ),
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  readOnly: true,
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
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
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20, top: 20),
                child: TextFormField(
                  controller: endDatePickerController,
                  decoration: InputDecoration(
                    labelText: 'timeTrackerJourney_Filter_endDate'.tr(),
                  ),
                  onSaved: (String? value) {},
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _endDateValidate,
                  onTap: () {
                    openDatePicker(context, false);
                  },
                ),
              ),
              Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20, top: 20, bottom: 20),
                  child: DropdownSearch<Project>(
                      key: UniqueKey(),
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
                      itemAsString: (Project project) =>
                          TextUtil.unescape(project.projectName ?? ""),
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
                        bloc.selectedProject = project;
                      },
                      selectedItem: bloc.selectedProject)),
              Padding(
                // alignment: Alignment.topLeft,
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Divider(
                  color: Theme.of(context).colorScheme.outline, //appCustomLightGray,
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
                            bloc.selectedProject = null;
                            startDate = DateTime.now();
                            endDate = DateTime.now();
                            setState(() {});
                          },
                          child: Text('filter_reset_button_title'.tr().toUpperCase(),
                              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w500,
                                  color: Theme.of(context).colorScheme.primary))),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          backgroundColor: Theme.of(context).colorScheme.primary,
                          shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.all(Radius.circular(8))),
                        ),
                        onPressed: () {
                          if (startDatePickerController.text.isNotEmpty) {
                            widget.filter["start_date"] = startDatePickerController.text;
                          }
                          if (endDatePickerController.text.isNotEmpty) {
                            widget.filter["end_date"] = endDatePickerController.text;
                          }
                          if (bloc.selectedProject != null) {
                            widget.filter["project_id"] = bloc.selectedProject?.projectId ?? "";
                            widget.filter["project_name"] = bloc.selectedProject?.projectName ?? "";
                          }
                          if (startDate.compareTo(endDate) > 0) {
                            // context.showSnackBar(
                            //     'timeOffJourney_addTimeOffScreen_dateValidation'
                            //         .tr());
                            final isValidForm = bloc.formKey.currentState?.validate() ?? false;
                            if (!isValidForm) {
                              bloc.autoValidateMode = AutovalidateMode.always;
                            } else {
                              bloc.autoValidateMode = AutovalidateMode.disabled;
                            }

                            return;
                          }
                          Navigator.pop(
                            context,
                            widget.filter,
                          );
                        },
                        child: Text('filter_submit_button_title'.tr().toUpperCase(),
                            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: Theme.of(context).colorScheme.surface)),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16)
            ]));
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
        startDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      } else {
        endDate = pickedDate;
        endDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      }
    });
  }

  String? _endDateValidate(String? text) {
    if (startDate.compareTo(endDate) > 0) {
      // context.showSnackBar(
      //     'timeOffJourney_addTimeOffScreen_dateValidation'
      //         .tr());
      return 'timeOffJourney_addTimeOffScreen_dateValidation'.tr();
    }
    return null;
  }
}
