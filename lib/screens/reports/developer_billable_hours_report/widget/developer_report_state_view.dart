import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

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
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<DeveloperReportBloc>().fetchReport();
        },
      );
    }

    return StateView(
      icon: Assets.icNoData,
      title: 'reportJourney_developerReport_title'.tr(),
      message: 'reportJourney_developerReport_noData'.tr(),
    );
  }
}
