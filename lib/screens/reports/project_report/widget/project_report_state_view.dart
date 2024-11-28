import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import '../bloc/project_report_event.dart';
import '../bloc/project_report_state.dart';
import '../project_report_bloc.dart';

class ProjectReportStateView extends StatelessWidget {
  final ProjectReportState state;

  const ProjectReportStateView({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is ProjectReportLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is ProjectReportErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<ProjectReportBloc>().add(ProjectReportFetchEvent(
              startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
            endDate:  DateTime.now().subtract(const Duration(days: 1)),
            projectId: "95"
          ));
        },
      );
    }

    return StateView(
      title: 'reportJourney_projectReport_title'.tr(),
      message: 'reportJourney_projectReport_noData'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<ProjectReportBloc>().add(ProjectReportFetchEvent(
            startDate: DateTime(DateTime.now().year, DateTime.now().month, 1),
            endDate: DateTime.now().subtract(const Duration(days: 1)),
          projectId: "95"
        ));
      },
    );
  }
}
