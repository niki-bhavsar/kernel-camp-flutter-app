import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/calendar_events.dart';
import '../bloc/calendar_state.dart';
import '../calendar_bloc.dart';

class CalendarStateView extends StatelessWidget {
  final CalendarState state;


  const CalendarStateView(
      {super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
      if (st is CalendarLoadingState) {
        return const ProgressView(
          isLoading: true,
          child:  SizedBox(),
        );
      } else if (st is CalendarErrorState) {
        return StateView(
          title: 'stateView_message'.tr(),
          message: st.error,
          action: 'tryAgain_button_title'.tr(),
          onAction: () {
            context.read<CalendarBloc>().add(CalendarFetchEvent());
          },
        );
      }

      return StateView(
          title: 'stateView_message'.tr(),
          message: 'noData_message'.tr(),
          action: 'action_try_again'.tr(),
          onAction: () {
            context.read<CalendarBloc>().add(CalendarFetchEvent());
          });
  }
}
