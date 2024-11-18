import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/manage_user_skills_event.dart';
import 'bloc/manage_user_skills_state.dart';
import 'manage_user_skills_bloc.dart';
import 'widget/manage_user_skill_card.dart';
import 'widget/manage_user_skills_state_view.dart';

class ManageUserSkillsPage extends StatelessWidget {
  const ManageUserSkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.manageSkills.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => ManageUserSkillsBloc(
        profileRepository: context.read<ProfileRepository>(),
      )..add(ManageUserSkillsFetchEvent()),
      child: ScaffoldBody(
        child: _ManageUserSkillsScaffold(),
      ),
    );
  }
}

class _ManageUserSkillsScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        forceMaterialTransparency: true,
        title: Text('profileJourney_manageProfileScreen_skills'.tr()),
        centerTitle: false,
        actions: [
          TextButton(
            onPressed: () {
              var bloc = context.read<ManageUserSkillsBloc>();
              if (bloc.selectedSkills.isNotEmpty) {
                context.read<ManageUserSkillsBloc>().add(ManageUserSkillsSaveEvent());
              }
            },
            child: Text('profileJourney_manageSkills_saveButton_title'.tr()),
          ),
        ],
      ),
      body: BlocConsumer<ManageUserSkillsBloc, ManageUserSkillsState>(
        listener: (context, state) {
          if (state is ManageUserSkillsErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
          if (state is ManageUserSkillsResultState && state.isSaveData) {
            context.read<ManageUserSkillsBloc>().add(ManageUserSkillsFetchEvent());
          }
        },
        builder: (context, state) {
          var bloc = context.read<ManageUserSkillsBloc>();
          for (var skill in bloc.expertises) {
            if (skill.expertiseLevel > 0) {
              bloc.selectedSkills.add(skill);
            }
          }
          if (state is ManageUserSkillsResultState && state.isSaveData) {
            context.showSnackBar('profileJourney_manageProfileScreen_skills_successMessage'.tr());
          }
          if (state is ManageUserSkillsResultState && bloc.expertises.isNotEmpty) {
            return _ManageUserSkillsList(
              expertises: bloc.expertises,
            );
          } else {
            return ManageUserSkillsStateView(state: state);
          }
        },
      ),
    );
  }
}

class _ManageUserSkillsList extends StatefulWidget {
  final List<Expertise> expertises;

  const _ManageUserSkillsList({required this.expertises});

  @override
  State<_ManageUserSkillsList> createState() => _ManageUserSkillsListState();
}

class _ManageUserSkillsListState extends State<_ManageUserSkillsList> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Expanded(
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 1),
            itemCount: widget.expertises.length,
            itemBuilder: (BuildContext context, int index) {
              return ManageUserSkillsCard(
                expertise: widget.expertises[index],
              );
            },
            separatorBuilder: (context, index) {
              return const SizedBox(height: 1);
            },
          ),
        )
      ],
    );
  }
}
