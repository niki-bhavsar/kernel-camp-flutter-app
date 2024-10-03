import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/holiday_event.dart';
import '../bloc/holiday_state.dart';
import '../holiday_bloc.dart';


class HolidayStateView extends StatelessWidget {
  final HolidayState state;
  final Map<String, String> filter;

  const HolidayStateView(
      {super.key, required this.state, required this.filter});

  @override
  Widget build(BuildContext context) {
    var st = state;
      if (st is HolidayLoadingState) {
        return const ProgressView(
          isLoading: true,
          child:  SizedBox(),
        );
      } else if (st is HolidayErrorState) {
        return StateView(
          title: 'stateView_message'.tr(),
          message: st.error,
          action: 'tryAgain_button_title'.tr(),
          onAction: () {
            context.read<HolidayBloc>().add(HolidayFetchEvent(filters: filter));
          },
        );
      }

    return StateView(
        title: 'holidayJourney_holidayScreen_title'.tr(),
        message: 'holidayJourney_holidayScreen_noData'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<HolidayBloc>().add(HolidayFetchEvent(filters: filter));
        });
  }
}
