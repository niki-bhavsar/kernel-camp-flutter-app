import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/profile_state.dart';
import '../profile_cubit.dart';

class ProfileStateView extends StatelessWidget {
  final ProfileState state;

  const ProfileStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is ProfileLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is ProfileErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<ProfileCubit>().fetchProfileData();
        },
      );
    }

    return StateView(
      title: 'profileJourney_profileScreen_title'.tr(),
      message: 'noData_message'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<ProfileCubit>().fetchProfileData();
      },
    );
  }
}
