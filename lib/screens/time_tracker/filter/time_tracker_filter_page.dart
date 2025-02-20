import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/project.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import 'package:searchfield/searchfield.dart';

import '../list/bloc/time_tracker_event.dart';
import '../list/bloc/time_tracker_state.dart';
import '../list/time_tracker_bloc.dart';
import 'model/time_tracker_filter.dart';

class TimeTrackerFilterPage extends StatelessWidget {
  final TimeTrackerFilter filter;

  static Future show(BuildContext ctx, TimeTrackerFilter filter) async {
    return showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      builder: (BuildContext context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          constraints: const BoxConstraints(maxHeight: 500),
          child: TimeTrackerFilterPage(filter: filter),
        ),
      ),
    );
  }

  const TimeTrackerFilterPage({super.key, required this.filter});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.timeCardFilter.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => TimeTrackerBloc(
        timeCardRepository: context.read<TimeCardRepository>(),
        contactRepository: context.read<ContactRepository>(),
      )..add(TimeTrackerFetchProjectEvent()),
      child: BlocConsumer<TimeTrackerBloc, TimeTrackerState>(
        listener: (context, state) {
          if (state is TimeTrackerErrorState && state.error?.isAuthError() == true) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is TimeTrackerResultState) {
            return TimeTrackerFilterPageView(filter: filter);
          } else if (state is TimeTrackerErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              icon: Assets.icFailure,
              message: state.message,
            );
          }
          return Center(
            child: ProgressView(
              isLoading: state is TimeTrackerLoadingState,
              child: const SizedBox(),
            ),
          );
        },
      ),
    );
  }
}

class TimeTrackerFilterPageView extends StatefulWidget {
  final TimeTrackerFilter filter;

  const TimeTrackerFilterPageView({
    super.key,
    required this.filter,
  });

  @override
  State<TimeTrackerFilterPageView> createState() => _TimeTrackerFilterPageViewState();
}

class _TimeTrackerFilterPageViewState extends State<TimeTrackerFilterPageView> {
  TextEditingController projectController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();

  //
  late TimeTrackerFilter _filter;
  final _contactSearchKey = UniqueKey();
  final _projectSearchKey = UniqueKey();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _filter = widget.filter.copy();
    nameController.text = _filter.contact?.fullName() ?? "";
    projectController.text = _filter.project?.projectName ?? "";
    startDatePickerController.text = IntlUtil.convertDateToSting(_filter.startDate) ?? "";
    endDatePickerController.text = IntlUtil.convertDateToSting(_filter.endDate) ?? "";
  }

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<TimeTrackerBloc>();
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: bloc.formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.topLeft,
              child: Text(
                'timeTrackerJourney_Filter_title'.tr(),
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
            ),
            const SizedBox(height: 24),
            SearchField<Contact>(
              key: _contactSearchKey,
              hint: 'timeTrackerJourney_addTimeCard_contactName'.tr(),
              searchInputDecoration: SearchInputDecoration(
                label: Text('timeTrackerJourney_addTimeCard_contactName'.tr()),
                searchStyle: Theme.of(context).textTheme.titleMedium,
                suffixIcon: _filter.contact == null
                    ? null
                    : IconButton(
                        onPressed: () {
                          setState(() {
                            nameController.text = "";
                            _filter.contact = null;
                          });
                        },
                        icon: Icon(
                          Icons.highlight_remove_rounded,
                        ),
                      ),
              ),
              suggestionState: Suggestion.expand,
              maxSuggestionsInViewPort: 5,
              controller: nameController,
              selectedValue: _filter.contact == null
                  ? null
                  : SearchFieldListItem(
                      _filter.contact!.fullName(),
                    ),
              onSuggestionTap: (widget) {
                nameController.text = widget.item?.fullName() ?? "";
                _filter.contact = widget.item;
              },
              suggestions: context
                  .read<ContactRepository>()
                  .getCacheVadodaraOfficeContacts()
                  .map(
                    (contact) => SearchFieldListItem<Contact>(
                      contact.fullName(),
                      item: contact,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          contact.fullName(),
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            TextFormField(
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
            const SizedBox(height: 16),
            TextFormField(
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
            const SizedBox(height: 16),
            SearchField<Project>(
              key: _projectSearchKey,
              hint: 'timeTrackerJourney_addTimeCard_projectName'.tr(),
              searchInputDecoration: SearchInputDecoration(
                label: Text('timeTrackerJourney_addTimeCard_projectName'.tr()),
                searchStyle: Theme.of(context).textTheme.titleMedium,
                suffixIcon: _filter.project == null
                    ? null
                    : IconButton(
                        onPressed: () {
                          projectController.text = "";
                          _filter.project = null;
                        },
                        icon: Icon(
                          Icons.highlight_remove_rounded,
                        ),
                      ),
              ),
              suggestionState: Suggestion.expand,
              maxSuggestionsInViewPort: 5,
              controller: projectController,
              selectedValue: _filter.project == null
                  ? null
                  : SearchFieldListItem(
                      _filter.project?.projectName ?? "",
                    ),
              onSuggestionTap: (widget) {
                projectController.text = widget.item?.projectName ?? "";
                _filter.project = widget.item;
              },
              suggestions: bloc.projects
                  .map(
                    (project) => SearchFieldListItem<Project>(
                      project.projectName ?? "",
                      item: project,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          project.projectName ?? "",
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 16),
            Divider(
              color: Theme.of(context).colorScheme.outline,
              thickness: 1,
            ),
            const SizedBox(height: 16),
            Row(
              children: <Widget>[
                Expanded(
                  flex: 1,
                  child: OutlinedButton(
                    onPressed: () {
                      _filter.reset();
                      Navigator.pop(context, _filter);
                    },
                    child: Text(
                      'filter_reset_button_title'.tr().toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  flex: 1,
                  child: FilledButton(
                    onPressed: () {
                      final isValidForm = bloc.formKey.currentState?.validate() ?? false;
                      if (isValidForm) {
                        Navigator.pop(context, _filter);
                      } else {
                        setState(() {
                          bloc.autoValidateMode = AutovalidateMode.always;
                        });
                      }
                    },
                    child: Text(
                      'filter_submit_button_title'.tr().toUpperCase(),
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            color: Theme.of(context).colorScheme.surface,
                          ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16)
          ],
        ),
      ),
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
      if (isStartDate) {
        _filter.startDate = pickedDate;
        startDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      } else {
        _filter.endDate = pickedDate;
        endDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      }
    });
  }

  String? _endDateValidate(String? text) {
    final startDate = _filter.startDate;
    final endDate = _filter.endDate;

    if (startDate == null || endDate == null) return null;

    if (startDate.compareTo(endDate) > 0) {
      return 'timeOffJourney_addTimeOffScreen_dateValidation'.tr();
    }
    return null;
  }
}
