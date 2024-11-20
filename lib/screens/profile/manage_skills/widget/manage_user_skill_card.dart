import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';

class ManageUserSkillsCard extends StatefulWidget {
  final Expertise expertise;

  const ManageUserSkillsCard({super.key, required this.expertise});

  @override
  State<ManageUserSkillsCard> createState() => _ManageUserSkillsCardState();
}

class _ManageUserSkillsCardState extends State<ManageUserSkillsCard> {
  @override
  Widget build(BuildContext context) {
    var skill = _skillsText(widget.expertise.expertiseLevel);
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
                color: _skillsBackgroundColor(widget.expertise.expertiseLevel),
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
              setState(() {
                widget.expertise.isChanged = true;
                widget.expertise.expertiseLevel = value;
              });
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
