import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:kernel_camp/widget/app_dialog.dart';

import '../../../../data/entity/model/device.dart';
import '../../../../theme/assets.dart';
import '../../../../util/intl_util.dart';
import '../bloc/linked_devices_event.dart';
import '../linked_devices_bloc.dart';

class LinkedDevicesCard extends StatelessWidget {
  final Device device;
  final bool isActive;

  const LinkedDevicesCard({super.key, required this.device, this.isActive = false});

  @override
  Widget build(BuildContext context) {
    String strIcon = "";
    if (device.devPlatform == "web") {
      strIcon = Assets.icWeb;
    } else if (device.devPlatform == "ios") {
      strIcon = Assets.icIOS;
    } else {
      strIcon = Assets.icAndroid;
    }

    return Card(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: ListTile(
          visualDensity: const VisualDensity(vertical: 1),
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          title: Row(
            children: [
              Text(
                device.deviceHardware ?? "",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                      color: Theme.of(context).colorScheme.shadow,
                    ),
              ),
              const Spacer(),
              if (isActive)
                Container(
                  alignment: Alignment.center,
                  width: 84,
                  height: 24,
                  decoration: BoxDecoration(
                    border: Border.all(
                      color: Theme.of(context).colorScheme.surface,
                      width: 1,
                    ),
                    color: Colors.green[400]!,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text(
                    "This device",
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: Theme.of(context).colorScheme.surface,
                        ),
                  ),
                ),
            ],
          ),
          subtitle: Text(
            "Last active on ${IntlUtil.convertDateToStingLastAccessTime(device.lastAccessTime) ?? ""}",
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w400,
                  color: Theme.of(context).colorScheme.shadow,
                ),
          ),
          leading: CircleAvatar(
            backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: SvgPicture.asset(
                strIcon,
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
            if (!isActive) _showLogoutDialog(context, device);
          },
        ));
  }

  Future<void> _showLogoutDialog(BuildContext rootContext, Device device) {
    return AppDialog(
      title: 'profileJourney_linkedDeviceScreen_removeDevice_title'.tr(),
      message:
          '${'profileJourney_linkedDeviceScreen_removeDevice_message'.tr()} "${device.deviceHardware}"?',
      positiveText: 'settingsJourney_logoutDialog_title'.tr().toUpperCase(),
      negativeText: 'dialog_button_labelCancel'.tr().toUpperCase(),
      onPositiveClick: () {
        rootContext.read<LinkedDevicesBloc>().add(LinkedDevicesLogoutEvent(device.id ?? ""));
      },
    ).show(rootContext);
  }
}
