import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/reports/insights/insights_bloc.dart';
import 'package:kernel_camp/screens/reports/insights/state/insights_state.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

class InsightStateView extends StatelessWidget {
  final InsightsState state;

  const InsightStateView({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is InsightsLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is InsightsErrorState) {
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<InsightsBloc>().fetchReports();
        },
      );
    }
    return StateView(
      icon: Assets.icNoData,
      title: 'Reports!'.tr(),
      message: 'No reports found'.tr(),
    );
  }
}
