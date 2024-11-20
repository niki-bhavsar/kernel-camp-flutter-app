import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/manage_timecard_event.dart';
import '../bloc/manage_timecard_state.dart';
import '../manage_timecard_bloc.dart';

class ManageTimeCardStateView extends StatelessWidget {
  final ManageTimeCardState state;

  const ManageTimeCardStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is ManageTimeCardErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<ManageTimeCardBloc>().add(FetchProjectsEvent());
        },
      );
    }

    return ProgressView(
      isLoading: state is ManageTimeCardLoadingState,
      child: const SizedBox(),
    );
  }
}
