import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/time_card.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/time_tracker/manage/widget/timecard_form_view.dart';
import 'package:kernel_camp/widget/app_dialog.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/manage_timecard_event.dart';
import 'bloc/manage_timecard_state.dart';
import 'manage_timecard_bloc.dart';
import 'widget/timecard_state_view.dart';

class ManageTimeCardPage extends StatelessWidget {
  final TimeCard? timeCard;
  final bool readOnly;

  const ManageTimeCardPage({
    super.key,
    this.timeCard,
    this.readOnly = false,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ManageTimeCardBloc(
        timeCardRepository: context.read<TimeCardRepository>(),
        contactRepository: context.read<ContactRepository>(),
        sessionPref: context.read<SessionPref>(),
        timeCard: timeCard,
      )..add(FetchProjectsEvent()),
      child: ScaffoldBody(
        child: _TimeCardFormScaffold(
          timeCard: timeCard,
          readOnly: readOnly,
        ),
      ),
    );
  }
}

class _TimeCardFormScaffold extends StatelessWidget {
  final TimeCard? timeCard;
  final bool readOnly;

  const _TimeCardFormScaffold({
    this.timeCard,
    required this.readOnly,
  });

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.addTimeCard.logScreenView();

    // UI Widgets
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text(readOnly
            ? 'Time Card Detail'
            : (timeCard != null
                ? 'timeTrackerJourney_editTimeCard_title'.tr()
                : 'timeTrackerJourney_addTimeCard_title'.tr())),
        centerTitle: false,
        forceMaterialTransparency: true,
        actions: [
          if (timeCard != null && !readOnly)
            AppIconButton(
              icon: Icons.delete_outline_rounded,
              onPressed: () {
                _onDeleteClick(context);
              },
              color: Colors.red,
            ),
          SizedBox(width: 16),
        ],
      ),
      body: BlocConsumer<ManageTimeCardBloc, ManageTimeCardState>(
        listener: (context, state) {
          if (state is ManageTimeCardResultState) {
            if (state.isAdded) {
              context.showSnackBar('timeTrackerJourney_addTimeCard_successMessage'.tr());
            } else if (state.isUpdated) {
              context.showSnackBar('timeTrackerJourney_editTimeCard_successMessage'.tr());
            } else if (state.isDeleted) {
              context.showSnackBar('timeTrackerJourney_deleteTimeCard_successMessage'.tr());
            }
            _navigateBack(context);
          } else if (state is ManageTimeCardErrorState && state.error?.isAuthError() == true) {
            context.navigateAndReplace(AppRoute.login);
          } else if (state is ManageTimeCardFetchProjectState) {
            if (timeCard?.projectId != null) {
              context
                  .read<ManageTimeCardBloc>()
                  .add(FetchTaskEvent(projectId: timeCard?.projectId ?? ""));
            }
          }
        },
        builder: (context, state) {
          if (state is ManageTimeCardResultState ||
              state is ManageTimeCardFetchTaskState ||
              state is ManageTimeCardFetchProjectState) {
            return TimeCardFormView(timeCard: timeCard, readOnly: readOnly);
          } else {
            return ManageTimeCardStateView(state: state);
          }
        },
      ),
    );
  }

  _onDeleteClick(BuildContext context) async {
    AppDialog(
      title: 'Delete Time Card?',
      message: 'Are you sure you want to delete this time card from ${timeCard?.prjName}?',
      positiveText: 'action_ok'.tr(),
      negativeText: 'action_cancel'.tr(),
      onPositiveClick: () {
        final event = DeleteTimeCardEntryEvent(timeTrackerId: timeCard?.taskId ?? "");
        context.read<ManageTimeCardBloc>().add(event);
      },
    ).show(context);
  }

  _navigateBack(BuildContext context) {
    Timer(const Duration(seconds: 1), () {
      Navigator.of(context).pop();
    });
  }
}
