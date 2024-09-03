import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/screens/profile_journey/user_profile/profile_bloc.dart';
import 'package:kernel_camp/screens/profile_journey/user_profile/widget/profile_card.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/progress.dart';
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
      child: const _ProfileScaffold(),
    );
  }
}

class _ProfileScaffold extends StatelessWidget {
  const _ProfileScaffold();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProfileBloc, ProfileState>(
      builder: (context, state) {
        return Stack(
          children: [
            Scaffold(
              appBar: AppBar(
                title: Text('profileJourney_profileScreen_title'.tr()),
                centerTitle: false,
                actions: [
                  if (state is ProfileResultState &&
                      _isBirthdayToday(state.contact))
                    IconButton(
                      onPressed: () {
                        Share.share(_getMessage(
                          context,
                          contact: state.contact,
                          isBirthday: true,
                        ));
                      },
                      icon: const Icon(Icons.cake_outlined),
                    ),
                  if (state is ProfileResultState &&
                      _isWorkAnniversaryToday(state.contact))
                    IconButton(
                      onPressed: () {
                        Share.share(_getMessage(
                          context,
                          contact: state.contact,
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
              // floatingActionButton: FloatingActionButton(
              //   onPressed: () {
              //     // Add your onPressed code here!
              //   },
              //   child: const Icon(Icons.person_add_outlined, color: appCustomWhiteColor,),
              // ),
              body: Builder(
                builder: (con) {
                  if (state is ProfileResultState) {
                    return Stack(
                      children: [
                        ProfileView(
                          contact: state.contact,
                          expertise: state.expertise,
                        ),
                        if (_isBirthdayToday(state.contact))
                          IgnorePointer(
                              child: Lottie.asset(Assets.animBalloons)),
                        if (_isWorkAnniversaryToday(state.contact))
                          IgnorePointer(
                              child: Lottie.asset(Assets.animCelebration)),
                      ],
                    );
                  } else if (state is ProfileErrorState) {
                    return StateView(
                      title: 'stateView_message'.tr(),
                      message: state.error,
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

  String _getMessage(BuildContext context,
      {required Contact contact, bool isBirthday = true}) {
    String message = "Hi ${contact.firstName}, ";
    final profileBloc = context.read<ProfileBloc>();
    String signature =
        "${profileBloc.getUserName()} | ${profileBloc.getUserDepartment()} Team";
    if (isBirthday) {
      message +=
          "Wish you many many happy returns of the day! \uD83C\uDF89\uD83C\uDF82\n\n- $signature";
    } else {
      final year = DateTime.now().year - (contact.hireDate?.year ?? 0);
      final ordinal = getNumberOrdinal(year);
      message +=
          "Congratulations on your $ordinal work anniversary!! \uD83C\uDF89\n\n- $signature";
    }
    return message;
  }

  String getNumberOrdinal(int number) {
    final suffixes = [
      "th",
      "st",
      "nd",
      "rd",
      "th",
      "th",
      "th",
      "th",
      "th",
      "th"
    ];
    final index = number % 10;
    if (index >= 11 && index <= 12) {
      return "${number}th";
    } else {
      return number.toString() + suffixes[number % 10];
    }
  }

  bool _isBirthdayToday(Contact contact) {
    return contact.birthDate != null &&
        contact.birthDate?.isSameDayOfYear == true;
  }

  bool _isWorkAnniversaryToday(Contact contact) {
    return contact.hireDate != null &&
        contact.hireDate?.isSameDayOfYear == true;
  }
}
