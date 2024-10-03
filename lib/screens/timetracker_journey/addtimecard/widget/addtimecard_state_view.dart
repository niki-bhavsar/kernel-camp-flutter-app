import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../addtimecard_bloc.dart';
import '../bloc/addtimecard_event.dart';
import '../bloc/addtimecard_state.dart';



class AddTimeCardStateView extends StatelessWidget {
  final AddTimeCardState state;

  const AddTimeCardStateView(
      {super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is AddTimeCardErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<AddTimeCardBloc>().add(FetchProjectsEvent());
        },
      );
    }

    return ProgressView(
      isLoading: state is AddTimeCardLoadingState,
      child: const SizedBox(),
    );
  }
}
