import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';

import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/home_event.dart';
import '../bloc/home_state.dart';
import '../home_bloc.dart';

class HomeStateView extends StatelessWidget {
  final HomeState state;

  const HomeStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is HomeLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is HomeErrorState) {
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<HomeBloc>().add(HomeFetchDashboardDataEvent());
        },
      );
    }

    return StateView(
      icon: Assets.icNoData,
      title: 'stateView_message'.tr(),
      message: 'noData_message'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<HomeBloc>().add(HomeFetchDashboardDataEvent());
      },
    );
  }
}
