import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/entity/model/expertise.dart';
import '../manage_user_skills_bloc.dart';

class ManageUserSkillsCard extends StatefulWidget {
  final Expertise expertise;

  const ManageUserSkillsCard({super.key, required this.expertise});

  @override
  State<ManageUserSkillsCard> createState() => _ManageUserSkillsCardState();
}

class _ManageUserSkillsCardState extends State<ManageUserSkillsCard> {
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
