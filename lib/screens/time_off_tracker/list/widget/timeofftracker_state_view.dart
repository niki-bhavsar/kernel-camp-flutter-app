import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';

import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/timeofftracker_event.dart';
import '../bloc/timeofftracker_state.dart';
import '../timeofftracker_bloc.dart';

class TimeOffTrackerStateView extends StatelessWidget {
  final TimeOffTrackerState state;

  const TimeOffTrackerStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is TimeOffTrackerLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is TimeOffTrackerErrorState) {
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFetchEvent());
        },
      );
    }

    return StateView(
        icon: Assets.icFailure,
        title: 'timeOffJourney_timeOffScreen_title'.tr(),
        message: 'timeOffJourney_timeOffScreen_noData'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<TimeOffTrackerBloc>().add(TimeOffTrackerFetchEvent());
        });
  }
}
