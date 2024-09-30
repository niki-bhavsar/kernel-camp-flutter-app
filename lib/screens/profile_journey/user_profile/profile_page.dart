import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/firebase/messaging/messaging_handler.dart';
import 'package:kernel_camp/screens/profile_journey/user_profile/profile_bloc.dart';
import 'package:kernel_camp/screens/profile_journey/user_profile/widget/profile_card.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/state_view.dart';
import 'package:lottie/lottie.dart';
import 'package:share_plus/share_plus.dart';

import 'bloc/profile_event.dart';
import 'bloc/profile_state.dart';

class ProfilePage extends StatelessWidget {
  final String profileId;

  const ProfilePage({super.key, required this.profileId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileBloc(
        contactRepository: GetIt.instance.get<ContactRepository>(),
        sessionPref: GetIt.instance.get<SessionPref>(),
      )..add(ProfileFetchEvent(contactId: profileId)),
      child: ScaffoldBody(
        child: _ProfileScaffold(profileId),
      ),
    );
  }
}

class _ProfileScaffold extends StatelessWidget {
  final String profileId;

  const _ProfileScaffold(this.profileId);

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              backgroundColor: Colors.transparent,
              appBar: AppBar(
                title: Text('profileJourney_profileScreen_title'.tr()),
                centerTitle: false,
                forceMaterialTransparency: true,
                actions: [
                  if (state is ProfileResultState && _isBirthdayToday(state.contact))
                    IconButton(
                      onPressed: () {
                        Share.share(MessagingHandler.getMessage(
                          state.contact,
                          isBirthday: true,
                        ));
                      },
                      icon: const Icon(Icons.cake_outlined),
                    ),
                  if (state is ProfileResultState && _isWorkAnniversaryToday(state.contact))
                    IconButton(
                      onPressed: () {
                        Share.share(MessagingHandler.getMessage(
                          state.contact,
                          isBirthday: false,
                        ));
                      },
                      icon: const Icon(Icons.celebration_outlined),
                    ),
                  if (state is ProfileResultState)
                    IconButton(
                      onPressed: () {
                        var contact = state.contact;
                        final info =
                            "${contact.fullName()}\nDesignation: ${contact.designation()}\nMobile: ${contact.phone}\nEmail: ${contact.email}";
                        Share.share(info);
                      },
                      icon: const Icon(Icons.share_outlined),
                    ),
                ],
              ),
              body: Builder(
                builder: (con) {
                  if (state is ProfileResultState) {
                    var bloc = context.read<ProfileBloc>();
                    return Stack(
                      children: [
                        ProfileView(
                          contact: state.contact,
                          expertise: state.expertise,
                          showBirthDate: bloc.showBirthDate,
                        ),
                        if (_isBirthdayToday(state.contact))
                          IgnorePointer(child: Lottie.asset(Assets.animBalloons)),
                        if (_isWorkAnniversaryToday(state.contact))
                          IgnorePointer(child: Lottie.asset(Assets.animCelebration)),
                      ],
                    );
                  } else if (state is ProfileErrorState) {
                    return StateView(
                      title: 'stateView_message'.tr(),
                      message: state.error,
                      action: 'tryAgain_button_title'.tr(),
                      onAction: () {
                        context.read<ProfileBloc>().add(ProfileFetchEvent(contactId: profileId));
                      },
                    );
                  }
                  return ProgressView(
                    isLoading: state is ProfileLoadingState,
                    child: const SizedBox(),
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }

  bool _isBirthdayToday(Contact contact) {
    return contact.birthDate != null && contact.birthDate?.isSameDayOfYear == true;
  }

  bool _isWorkAnniversaryToday(Contact contact) {
    return contact.hireDate != null && contact.hireDate?.isSameDayOfYear == true;
  }
}
