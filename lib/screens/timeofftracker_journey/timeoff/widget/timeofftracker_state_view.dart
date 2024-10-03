import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/timeofftracker_event.dart';
import '../bloc/timeofftracker_state.dart';
import '../timeofftracker_bloc.dart';


class TimeOffTrackerStateView extends StatelessWidget {
  final TimeOffTrackerState state;

  const TimeOffTrackerStateView(
      {super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
      if (st is TimeOffTrackerLoadingState) {
        return const ProgressView(
          isLoading: true,
          child:  SizedBox(),
        );
      } else if (st is TimeOffTrackerErrorState) {
        return StateView(
          title: 'stateView_message'.tr(),
          message: st.error,
          action: 'tryAgain_button_title'.tr(),
          onAction: () {
            context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFetchEvent());
          },
        );
      }

    return StateView(
        title: 'timeOffJourney_timeOffScreen_title'.tr(),
        message: 'timeOffJourney_timeOffScreen_noData'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFetchEvent());
        });
  }
}
