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
        contentPadding: const EdgeInsets.symmetric(horizontal: 16),
        title: Text(
          contact.fullName(),
          style: Theme.of(context).textTheme.titleSmall,
        ),
        subtitle: Text(
          "${contact.userRole ?? ""}\t|\t${contact.department ?? ""}",
          style: Theme.of(context).textTheme.bodySmall,
        ),
        leading: Hero(
          tag: contact.fullName(),
          child: CircleProfileAvatar(
            width: 48,
            height: 48,
            imageUrl: contact.image,
          ),
        ),
        onTap: () {
          context.navigateAndPush2(AppRoute.profile, contact.id.toString());
        },
      ),
    );
  }
}

