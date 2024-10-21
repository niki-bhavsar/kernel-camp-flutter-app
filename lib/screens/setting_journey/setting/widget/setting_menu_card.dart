import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:kernel_camp/screens/setting_journey/setting/model/setting_menu.dart';

class SettingMenuCard extends StatelessWidget {
  final SettingMenu settingMenu;

  const SettingMenuCard({super.key, required this.settingMenu});

  @override
  Widget build(BuildContext context) {
    final icon = settingMenu.icon;
    return ListTile(
      tileColor: Theme.of(context).colorScheme.onInverseSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),
      title: Text(
        settingMenu.title,
        style: Theme.of(context).textTheme.titleMedium,
      ),
      trailing: const Icon(Icons.navigate_next_rounded),
      leading: icon == null
          ? null
          : CircleAvatar(
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: SvgPicture.asset(
                  icon,
                  width: 24,
                  height: 24,
                  colorFilter: ColorFilter.mode(
                    Theme.of(context).colorScheme.onSurface,
                    BlendMode.srcIn,
                  ),
                ),
              ),
            ),
      onTap: () {
        settingMenu.onTap(context);
      },
    );
  }
}
