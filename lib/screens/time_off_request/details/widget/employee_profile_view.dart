import 'package:flutter/material.dart';

import '../../../../widget/circle_profile_avatar.dart';

class EmployeeProfileView extends StatelessWidget {
  const EmployeeProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleProfileAvatar(
          imageUrl: "",
          size: 76,
        ),
        const SizedBox(width: 16),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "contact.fullName",
              style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(
              "email",
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            Text(
              "${"Role"}\t|\t${"department"}",
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w500, color: Theme.of(context).colorScheme.outline),
            ),
            Row(mainAxisSize: MainAxisSize.min, children: [
              Container(
                alignment: Alignment.center,
                width: 85,
                height: 24,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.surface,
                    width: 1,
                  ),
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  "2 days leave",
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.surface,
                      ),
                ),
              ),
              Container(
                alignment: Alignment.center,
                width: 70,
                height: 24,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).colorScheme.surface,
                    width: 1,
                  ),
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(100),
                ),
                child: Text(
                  "status",
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).colorScheme.surface,
                      ),
                ),
              )
            ]),
          ],
        ),
      ],
    );
  }
}
