import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';
import 'package:kernel_camp/extension/buid_context_extension.dart';
import 'package:kernel_camp/screens/profile_journey/manage_user_skills/bloc/manage_user_skills_state.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../../../data/repository/contact_repository.dart';
import '../../../widget/progress.dart';
import '../../../widget/state_view.dart';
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
          if (state is ManageUserSkillsResultState && state.isSaveData) {
            context.showSnackBar('profileJourney_manageProfileScreen_skills_successMessage'.tr());
          }
          if (state is ManageUserSkillsResultState) {
            var bloc = context.read<ManageUserSkillsBloc>();
            for (var skill in bloc.expertises) {
              if (skill.expertiseLevel > 0) {
                bloc.selectedSkills.add(skill);
              }
            }
            if (bloc.expertises.isEmpty) {
              return StateView(
                title: 'profileJourney_manageProfileScreen_skills'.tr(),
                message: 'profileJourney_manageProfileScreen_noData'.tr(),
                action: 'action_try_again'.tr(),
                onAction: () {
                  context.read<ManageUserSkillsBloc>().add(ManageUserSkillsFetchEvent());
                },
              );
            } else {
              return _ManageUserSkillsList(
                expertises: bloc.expertises,
              );
            }
          } else if (state is ManageUserSkillsErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              message: state.error,
              action: 'tryAgain_button_title'.tr(),
              onAction: () {
                context.read<ManageUserSkillsBloc>().add(ManageUserSkillsFetchEvent());
              },
            );
          }
          return ProgressView(
            isLoading: state is ManageUserSkillsLoadingState,
            child: const SizedBox(),
          );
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
              return _ManageUserSkillsCard(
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

class _ManageUserSkillsCard extends StatefulWidget {
  final Expertise expertise;

  const _ManageUserSkillsCard({required this.expertise});

  @override
  State<_ManageUserSkillsCard> createState() => _ManageUserSkillsCardState();
}

class _ManageUserSkillsCardState extends State<_ManageUserSkillsCard> {
  bool isChanged = false;
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<ManageUserSkillsBloc>();
    if (isChanged == false) {
      selectedIndex = widget.expertise.expertiseLevel;
    }
    var skill = _skillsText(selectedIndex);
    return Container(
      color: Theme.of(context).colorScheme.surface,
      margin: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
      child: ListTile(
        title: Text(
          widget.expertise.expertiseTitle,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
        ),
        trailing: PopupMenuButton<int>(
            child: Container(
              alignment: Alignment.center,
              width: 141,
              height: 40,
              decoration: BoxDecoration(
                color: _skillsBackgroundColor(selectedIndex),
                borderRadius: BorderRadius.circular(100),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    skill == "N/A" ? "Select" : skill,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.surface),
                  ),
                  const SizedBox(width: 2),
                  Icon(
                    Icons.arrow_drop_down,
                    size: 16,
                    color: Colors.grey[800]!,
                  )
                ],
              ),
            ),
            onSelected: (value) {
              selectedIndex = value;
              _setSelectedValue(value);
              widget.expertise.expertiseLevel = value;
              for (Expertise skill in bloc.selectedSkills) {
                if (skill.expertiseId == widget.expertise.expertiseId) {
                  bloc.selectedSkills.remove(skill);
                  break;
                }
              }
              bloc.selectedSkills.add(widget.expertise);
            },
            itemBuilder: (BuildContext context) {
              return <PopupMenuEntry<int>>[
                const PopupMenuItem<int>(
                  value: 0,
                  child: Text("N/A"),
                ),
                const PopupMenuItem<int>(
                  value: 1,
                  child: Text("Learning"),
                ),
                const PopupMenuItem<int>(
                  value: 2,
                  child: Text("Novice"),
                ),
                const PopupMenuItem<int>(
                  value: 3,
                  child: Text("Experienced"),
                )
              ];
            }),
        onTap: () {},
      ),
    );
  }

  _setSelectedValue(int value) {
    isChanged = true;
    selectedIndex = value;
    setState(() {
      _skillsText(value);
    });
  }
}

Color _skillsBackgroundColor(int expertiseLevel) {
  switch (expertiseLevel) {
    case 1:
      return const Color(0xFFA0CFCD);
    case 2:
      return const Color(0xFFAED18D);
    case 3:
      return const Color(0xFF689F38);
    default:
      return const Color(0XFF9da09e);
  }
}

String _skillsText(int expertiseLevel) {
  switch (expertiseLevel) {
    case 1:
      return "Learning";
    case 2:
      return "Novice";
    case 3:
      return "Experienced";
    default:
      return "N/A";
  }
}
