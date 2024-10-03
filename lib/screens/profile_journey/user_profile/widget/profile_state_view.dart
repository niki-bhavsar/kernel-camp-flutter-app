import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/profile_event.dart';
import '../bloc/profile_state.dart';
import '../profile_bloc.dart';

class ProfileStateView extends StatelessWidget {
  final ProfileState state;
  final String profileId;

  const ProfileStateView(
      {super.key, required this.state, required this.profileId});

  @override
  Widget build(BuildContext context) {
    var st = state;
      if (st is ProfileLoadingState) {
        return const ProgressView(
          isLoading: true,
          child:  SizedBox(),
        );
      } else if (st is ProfileErrorState) {
        return StateView(
          title: 'stateView_message'.tr(),
          message: st.error,
          action: 'tryAgain_button_title'.tr(),
          onAction: () {
            context.read<ProfileBloc>().add(ProfileFetchEvent(contactId: profileId));
          },
        );
      }

    return StateView(
        title: 'profileJourney_profileScreen_title'.tr(),
        message: 'noData_message'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<ProfileBloc>().add(ProfileFetchEvent(contactId: profileId));
        });
  }
}
