import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/widget/error_state_view.dart';

import '../../../../widget/progress.dart';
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
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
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
