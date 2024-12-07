import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';

import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/timeoffrequest_event.dart';
import '../bloc/timeoffrequest_state.dart';
import '../timeoffrequest_bloc.dart';

class TimeOffRequestStateView extends StatelessWidget {
  final TimeOffRequestState state;

  const TimeOffRequestStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is TimeOffRequestLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is TimeOffRequestErrorState) {
      return StateView(
        icon: Assets.icFailure,
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<TimeOffRequestBloc>().add(TimeOffRequestFetchEvent());
        },
      );
    }

    return StateView(
        icon: Assets.icFailure,
        title: 'timeOffRequestJourney_timeOffRequestScreen_title'.tr(),
        message: 'timeOffRequestJourney_timeOffRequestScreen_noData'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<TimeOffRequestBloc>().add(TimeOffRequestFetchEvent());
        });
  }
}
