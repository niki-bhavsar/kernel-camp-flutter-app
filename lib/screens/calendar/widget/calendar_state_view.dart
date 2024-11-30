import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

import '../../../util/intl_util.dart';
import '../calendar_bloc.dart';
import '../state/calendar_state.dart';

class CalendarStateView extends StatelessWidget {
  final CalendarState state;
  final DateTime selectedDay;

  const CalendarStateView({super.key, required this.state, required this.selectedDay});

  @override
  Widget build(BuildContext context) {
    var st = state;
    var isToday = false;
    if (IntlUtil.calendarToSting(selectedDay) == IntlUtil.calendarToSting(DateTime.now())) {
      isToday = true;
    }
    if (st is CalendarLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is CalendarErrorState) {
      return StateView(
        title: 'common_unknownError_title'.tr(),
        message: st.error,
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<CalendarBloc>().fetchCalendarEvent();
        },
      );
    }

    return StateView(
      title: 'calendarScreen_emptyError_title'.tr(),
      message: isToday
          ? 'calendarScreen_emptyError_message'.tr()
          : 'No events found for ${IntlUtil.calendarToSting(selectedDay)}',
    );
  }
}
