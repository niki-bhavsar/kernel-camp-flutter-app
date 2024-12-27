import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/time_off_request.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/time_off_tracker/list/widget/time_off_leave_helper.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'time_off_request_details_bloc.dart';
import 'widget/leave_action_card.dart';
import 'widget/leave_balance_view.dart';
import 'widget/leave_info_card.dart';
import 'widget/leave_workflow_card.dart';

class TimeOffRequestDetailsPage extends StatelessWidget {
  final TimeOffRequest timeOffRequest;

  const TimeOffRequestDetailsPage({
    super.key,
    required this.timeOffRequest,
  });

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.timeOffRequestDetail.logScreenView();

    return BlocProvider(
      create: (_) => TimeOffRequestDetailsCubit(
        timeOffRepository: context.read<TimeOffRepository>(),
        timeOffRequest: timeOffRequest,
      )..fetchManager(),
      child: ScaffoldBody(
        child: _TimeOffRequestDetailsScaffold(timeOffRequest: timeOffRequest),
      ),
    );
  }
}

class _TimeOffRequestDetailsScaffold extends StatelessWidget {
  final TimeOffRequest timeOffRequest;

  const _TimeOffRequestDetailsScaffold({
    required this.timeOffRequest,
  });

  bool shouldDisplayTimeOffAction(BuildContext context) {
    var userId = context.read<SessionPref>().getUserId();
    return TimeOffLeaveHelper.isPendingLeave(timeOffRequest.status) &&
        (timeOffRequest.workflow.firstOrNull?.userId == userId ||
            context.read<SessionPref>().isAdmin());
  }

  @override
  Widget build(BuildContext context) {
    bool displayTimeOffAction = shouldDisplayTimeOffAction(context);
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('timeOffRequestJourney_timeOffRequestDetailsScreen_title'.tr()),
          centerTitle: false,
          forceMaterialTransparency: true,
        ),
        body: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          children: [
            LeaveInfoCard(timeOffRequest: timeOffRequest),
            SizedBox(height: 16),
            if (timeOffRequest.leaveInfo != null)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: LeaveBalanceView(leaveInfo: timeOffRequest.leaveInfo!),
                ),
              ),
            SizedBox(height: 16),
            if (displayTimeOffAction) LeaveActionCard(timeOffRequest: timeOffRequest),
            if (displayTimeOffAction) SizedBox(height: 16),
            LeaveWorkflowCard(workflows: timeOffRequest.workflow),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
