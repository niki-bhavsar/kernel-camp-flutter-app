import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import 'package:kernel_camp/extension/buid_context_extension.dart';
import 'package:kernel_camp/screens/profile_journey/manage_user_skills/bloc/manage_user_skills_state.dart';
import 'package:kernel_camp/screens/profile_journey/manage_user_skills/widget/manage_user_skill_card.dart';
import 'package:kernel_camp/screens/profile_journey/manage_user_skills/widget/manage_user_skills_state_view.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import '../../../data/repository/contact_repository.dart';
import 'bloc/manage_user_skills_event.dart';
import 'manage_user_skills_bloc.dart';

class ManageUserSkillsPage extends StatelessWidget {
  const ManageUserSkillsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ManageUserSkillsBloc(
        contactRepository: GetIt.instance.get<ContactRepository>(),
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
