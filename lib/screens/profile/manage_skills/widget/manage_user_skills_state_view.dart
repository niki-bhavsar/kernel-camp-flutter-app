import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';

import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/manage_user_skills_event.dart';
import '../bloc/manage_user_skills_state.dart';
import '../manage_user_skills_bloc.dart';

class ManageUserSkillsStateView extends StatelessWidget {
  final ManageUserSkillsState state;

  const ManageUserSkillsStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is ManageUserSkillsLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is ManageUserSkillsErrorState) {
      return ErrorStateView(
        error: st.error,
        message: st.message,
        onTryAgain: () {
          context.read<ManageUserSkillsBloc>().add(ManageUserSkillsFetchEvent());
        },
      );
    }

    return StateView(
      icon: Assets.icNoData,
      title: 'profileJourney_manageProfileScreen_skills'.tr(),
      message: 'profileJourney_manageProfileScreen_noData'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<ManageUserSkillsBloc>().add(ManageUserSkillsFetchEvent());
      },
    );
  }
}
