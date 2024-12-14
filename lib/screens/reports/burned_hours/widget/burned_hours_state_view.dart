import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import '../bloc/burned_hours_state.dart';
import '../burned_hours_bloc.dart';

class BurnedHoursStateView extends StatelessWidget {
  final BurnedHoursState state;

  const BurnedHoursStateView({
    super.key,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is BurnedHoursLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is BurnedHoursErrorState) {
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<BurnedHoursBloc>().fetchReport();
        },
      );
    }

    return StateView(
      icon: Assets.icNoData,
      title: 'reportJourney_deepDiveReport_title'.tr(),
      message: 'reportJourney_deepDiveReport_noData'.tr(),
    );
  }
}
