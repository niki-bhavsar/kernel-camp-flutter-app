import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/widget/circle_profile_avatar.dart';

class EmployeeCard extends StatelessWidget {
  final Contact contact;

  const EmployeeCard({super.key, required this.contact});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12),
        title: Text(
          contact.fullName(),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        subtitle: Row(
          children: [
            Text(
              "${contact.userRole ?? ""}\t",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w500),
            ),
            Text(
              "|\t${contact.department ?? ""}",
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
        leading: CircleProfileAvatar(
          size: 48,
          imageUrl: contact.image,
        ),
        onTap: () {
          context.navigateAndPush2(AppRoute.profile, contact.id.toString());
        },
      ),
    );
  }
}
