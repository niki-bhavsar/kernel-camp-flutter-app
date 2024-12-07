import 'package:flutter/material.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';

import 'employee_card.dart';

class EmployeeList extends StatelessWidget {
  final List<Contact> contacts;

  const EmployeeList({super.key, required this.contacts});

  @override
  Widget build(BuildContext context) {
    if (contacts.isEmpty) {
      return const Center(
        child: Text(
          "No employee found",
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: contacts.length,
      itemBuilder: (BuildContext context, int index) {
        return EmployeeCard(contact: contacts[index]);
      },
      separatorBuilder: (context, index) {
        return const SizedBox(height: 8);
      },
    );
  }
}
