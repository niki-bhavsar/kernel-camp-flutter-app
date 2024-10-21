import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/time_tracker_journey/list/bloc/time_tracker_event.dart';
import 'package:kernel_camp/screens/time_tracker_journey/list/bloc/time_tracker_state.dart';
import 'package:kernel_camp/screens/time_tracker_journey/list/time_tracker_bloc.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

class TimeTrackerStateView extends StatelessWidget {
  final TimeTrackerState state;

  const TimeTrackerStateView({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is TimeTrackerLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is TimeTrackerErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<TimeTrackerBloc>().add(TimeTrackerFetchEvent());
        },
      );
    }

    return StateView(
      title: 'timeTrackerJourney_timeTracker_title'.tr(),
      message: 'timeTrackerJourney_timeTracker_noData'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<TimeTrackerBloc>().add(TimeTrackerFetchEvent());
      },
    );
  }
}
