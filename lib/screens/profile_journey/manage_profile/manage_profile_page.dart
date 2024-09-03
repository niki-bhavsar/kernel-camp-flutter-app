import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:kernel_camp/app/routes.dart';
import 'model/manage_profile_menu.dart';

class ManageProfilePage extends StatelessWidget {
  const ManageProfilePage({super.key});

  static final List<ManageProfileMenu> _menus = <ManageProfileMenu>[
    // ManageProfileMenu(
    //   title: 'profileJourney_manageProfileScreen_info'.tr(),
    //   onTap: (context) {
    //   },
    // ),
    ManageProfileMenu(
      title: 'profileJourney_manageProfileScreen_skills'.tr(),
      onTap: (context) {
        context.navigateAndPush(AppRoute.manageUserSkills);
      },
    ),
    ManageProfileMenu(
      title: 'profileJourney_manageProfileScreen_changePassword'.tr(),
      onTap: (context) {
        context.navigateAndPush(AppRoute.changePassword);
      },
    ),
    // ManageProfileMenu(
    //   title: "Albums",
    //   onTap: (context) {
    //     context.navigateAndPush(AppRoute.albums);
    //   },
    // ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('profileJourney_manageProfileScreen_title'.tr()),
        centerTitle: false,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _menus.length,
        itemBuilder: (BuildContext context, int index) {
          return _ManageProfileMenuCard(menu: _menus[index]);
        },
        separatorBuilder: (context, index) {
          return const SizedBox(height: 8);
        },
      ),
    );
  }
}

class _ManageProfileMenuCard extends StatelessWidget {
  final ManageProfileMenu menu;

  const _ManageProfileMenuCard({required this.menu});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        title: Text(
          menu.title,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        trailing: const Icon(Icons.navigate_next_rounded),
        onTap: () {
          menu.onTap(context);
        },
      ),
    );
  }
}
