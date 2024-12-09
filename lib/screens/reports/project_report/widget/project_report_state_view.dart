import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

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
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<ProjectReportBloc>().fetchReport();
        },
      );
    }

    return StateView(
      icon: Assets.icNoData,
      title: 'reportJourney_projectReport_title'.tr(),
      message: 'reportJourney_projectReport_noData'.tr(),
    );
  }
}
