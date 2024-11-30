import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import '../bloc/developer_report_event.dart';
import '../bloc/developer_report_state.dart';
import '../developer_report_bloc.dart';

class DeveloperReportStateView extends StatelessWidget {
  final DeveloperReportState state;

  const DeveloperReportStateView({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is DeveloperReportLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is DeveloperReportErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<DeveloperReportBloc>().add(DeveloperReportFetchEvent(
              startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
              endDate: DateTime.now().subtract(const Duration(days: 1))));
        },
      );
    }

    return StateView(
      title: 'reportJourney_developerReport_title'.tr(),
      message: 'reportJourney_developerReport_noData'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<DeveloperReportBloc>().add(DeveloperReportFetchEvent(
            startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
            endDate: DateTime.now().subtract(const Duration(days: 1))));
      },
    );
  }
}
