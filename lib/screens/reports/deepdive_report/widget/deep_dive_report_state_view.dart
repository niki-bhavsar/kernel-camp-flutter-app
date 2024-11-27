import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import '../bloc/deep_dive_report_event.dart';
import '../bloc/deep_dive_report_state.dart';
import '../deep_dive_report_bloc.dart';

class DeepDiveReportStateView extends StatelessWidget {
  final DeepDiveReportState state;

  const DeepDiveReportStateView({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is DeepDiveReportLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is DeepDiveReportErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<DeepDiveReportBloc>().add(DeepDiveReportFetchEvent(
              startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
              endDate: DateTime.now().subtract(const Duration(days: 1))
          )
          );
        },
      );
    }

    return StateView(
      title: 'reportJourney_deepDiveReport_title'.tr(),
      message: 'reportJourney_deepDiveReport_noData'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<DeepDiveReportBloc>().add(DeepDiveReportFetchEvent(
            startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
            endDate: DateTime.now().subtract(const Duration(days: 1))));
      },
    );
  }
}
