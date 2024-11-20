import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/manage_personal_preference_event.dart';
import 'bloc/manage_personal_preference_state.dart';
import 'manage_personal_preference_bloc.dart';

class ManagePersonalPreferencePage extends StatelessWidget {
  const ManagePersonalPreferencePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.personalPreference.logScreenView();

    // UI Widgets
    final sessionPref = GetIt.instance.get<SessionPref>();
    String userId = sessionPref.getUserId();
    return BlocProvider(
      create: (_) => ManagePersonalPreferenceBloc(
        profileRepository: context.read<ProfileRepository>(),
      )..add(GetUserPreferenceEvent(userId)),
      child: ScaffoldBody(
        child: _ManagePersonalPreferenceScaffold(),
      ),
    ); //_ManagePersonalPreferenceScaffold();
  }
}

class _ManagePersonalPreferenceScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('profileJourney_manageProfileScreen_preferences'.tr()),
        centerTitle: false,
      ),
      body: BlocConsumer<ManagePersonalPreferenceBloc, ManagePersonalPreferenceState>(
        listener: (context, state) {
          if (state is ManagePersonalPreferenceResultState && !state.isGetPreference) {
            var bloc = context.read<ManagePersonalPreferenceBloc>();
            final sessionPref = GetIt.instance.get<SessionPref>();
            if (bloc.showBirthDate == true) {
              context.showSnackBar(
                  "Well! Now everyone know you are ${sessionPref.getUserAge()} years old!");
            } else {
              context.showSnackBar('profileJourney_managePreferenceScreen_secreteMessage'.tr());
            }
          }
          if (state is ManagePersonalPreferenceErrorState && !state.isAuthError) {
            context.showSnackBar(state.error);
          }
        },
        builder: (context, state) {
          return ProgressView(
            isLoading: state is ManagePersonalPreferenceLoadingState,
            child: _ManagePersonalPreferenceView(),
          );
        },
      ),
    );
  }
}

class _ManagePersonalPreferenceView extends StatefulWidget {
  @override
  State<_ManagePersonalPreferenceView> createState() => _ManagePersonalPreferenceViewState();
}

class _ManagePersonalPreferenceViewState extends State<_ManagePersonalPreferenceView> {
  bool _isShowBirthDate = true;

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<ManagePersonalPreferenceBloc>();
    _isShowBirthDate = bloc.showBirthDate;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: <Widget>[
              Text(
                'profileJourney_managePreferenceScreen_displayYear'.tr(),
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.shadow,
                    ),
              ),
              const Spacer(),
              Switch(
                value: _isShowBirthDate,
                activeColor: Theme.of(context).colorScheme.primary,
                onChanged: (bool value) {
                  setState(() {
                    var bloc = context.read<ManagePersonalPreferenceBloc>();
                    bloc.showBirthDate = value;
                    bloc.add(SaveUserPreferenceEvent());
                  });
                },
              )
            ],
          ),
        ),
      ],
    );
  }
}
