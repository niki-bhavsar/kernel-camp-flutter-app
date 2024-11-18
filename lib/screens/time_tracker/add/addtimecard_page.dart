import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'addtimecard_bloc.dart';
import 'bloc/addtimecard_event.dart';
import 'bloc/addtimecard_state.dart';
import 'widget/addtimecard_form_view.dart';
import 'widget/addtimecard_state_view.dart';

class AddTimeCardPage extends StatelessWidget {
  final TimeCard? timeCard;

  const AddTimeCardPage({super.key, required this.timeCard});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.addTimeCard.logScreenView();

    // UI Widgets
    final key = UniqueKey();
    return BlocProvider(
      create: (_) => AddTimeCardBloc(
        timeCardRepository: context.read<TimeCardRepository>(),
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
                  return AddTimeCardView(timeCard: timeCard, key: key);
                } else {
                  return AddTimeCardStateView(state: state);
                }
              },
            );
          }),
        ),
      ),
    );
  }
}
