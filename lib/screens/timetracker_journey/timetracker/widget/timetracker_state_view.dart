import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/timetracker_event.dart';
import '../bloc/timetracker_state.dart';
import '../timetracker_bloc.dart';


class TimetrackerStateView extends StatelessWidget {
  final TimetrackerState state;
  final Map<String, String> filter;

  const TimetrackerStateView(
      {super.key, required this.state, required this.filter});

  @override
  Widget build(BuildContext context) {
    var st = state;
      if (st is TimetrackerLoadingState) {
        return const ProgressView(
          isLoading: true,
          child:  SizedBox(),
        );
      } else if (st is TimetrackerErrorState) {
        return StateView(
          title: 'stateView_message'.tr(),
          message: st.error,
          action: 'tryAgain_button_title'.tr(),
          onAction: () {
            context.read<TimetrackerBloc>().add(TimetrackerFetchEvent(filters: filter));
          },
        );
      }

    return StateView(
        title: 'timeTrackerJourney_timeTracker_title'.tr(),
        message: 'timeTrackerJourney_timeTracker_noData'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<TimetrackerBloc>().add(TimetrackerFetchEvent(filters: filter));
        });
  }
}
