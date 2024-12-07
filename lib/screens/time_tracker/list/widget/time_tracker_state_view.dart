import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

import '../bloc/time_tracker_event.dart';
import '../bloc/time_tracker_state.dart';
import '../time_tracker_bloc.dart';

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
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<TimeTrackerBloc>().add(TimeTrackerFetchEvent());
        },
      );
    }

    return StateView(
      icon: Assets.icNoData,
      title: 'timeTrackerJourney_timeTracker_title'.tr(),
      message: 'timeTrackerJourney_timeTracker_noData'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<TimeTrackerBloc>().add(TimeTrackerFetchEvent());
      },
    );
  }
}
