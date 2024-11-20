import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/timeoffrequest_event.dart';
import 'bloc/timeoffrequest_state.dart';
import 'timeoffrequest_bloc.dart';
import 'widget/timeoff_request_list.dart';
import 'widget/timeofftracker_state_view.dart';

class TimeOffRequestPage extends StatelessWidget {
  const TimeOffRequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.timeOffRequest.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => TimeOffRequestBloc(
        timeOffRepository: context.read<TimeOffRepository>(),
      )..add(TimeOffRequestFetchEvent()),
      child: ScaffoldBody(
        child: _TimeOffRequestScaffold(),
      ),
    );
  }
}

class _TimeOffRequestScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('timeOffRequestJourney_timeOffRequestScreen_title'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
      ),
      body: BlocConsumer<TimeOffRequestBloc, TimeOffRequestState>(
        listener: (context, state) {
          if (state is TimeOffRequestErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is TimeOffRequestResultState && state.timeOffRequests.isNotEmpty) {
            return Expanded(
              child: TimeOffRequestList(
                timeOffRequestList: state.timeOffRequests,
              ),
            );
          } else {
            return TimeOffRequestStateView(state: state);
          }
        },
      ),
    );
  }
}
