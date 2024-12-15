import 'package:dropdown_search/dropdown_search.dart';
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
import 'package:kernel_camp/util/text_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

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
  TextEditingController nameController = TextEditingController();
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();

  //
  late TimeTrackerFilter _filter;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _filter = widget.filter.copy();
    nameController.text = _filter.contact?.fullName() ?? "";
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
            DropdownSearch<Contact>(
              key: UniqueKey(),
              enabled: _filter.shouldEnableContactFilter(),
              compareFn: (item1, item2) => item1.id == item2.id,
              items: (f, cs) => context.read<ContactRepository>().getCacheVadodaraOfficeContacts(),
              itemAsString: (Contact contact) => TextUtil.unescape(contact.fullName()),
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                  labelText: 'timeTrackerJourney_addTimeCard_contactName'.tr(),
                ),
              ),
              dropdownBuilder: (context, selectedItem) {
                return Text(
                  TextUtil.unescape(selectedItem?.fullName() ?? ""),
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
                    hintText: 'timeTrackerJourney_addTimeCard_contactName'.tr(),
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
              onChanged: (Contact? contact) async {
                _filter.contact = contact;
              },
              selectedItem: _filter.contact,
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
            DropdownSearch<Project>(
              key: UniqueKey(),
              items: (f, cs) => bloc.projects,
              selectedItem: _filter.project,
              itemAsString: (Project project) => TextUtil.unescape(project.projectName ?? ""),
              compareFn: (item1, item2) => item1.projectId == item2.projectId,
              onChanged: (Project? project) async {
                _filter.project = project;
              },
              decoratorProps: DropDownDecoratorProps(
                decoration: InputDecoration(
                  labelText: 'timeTrackerJourney_addTimeCard_projectName'.tr(),
                  contentPadding: EdgeInsets.all(16),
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
                showSelectedItems: true,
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
