import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/device.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'package:kernel_camp/widget/state_view.dart';
import '../../../data/repository/setting_repository.dart';
import 'bloc/linked_devices_event.dart';
import 'bloc/linked_devices_state.dart';
import 'linked_devices_bloc.dart';

class LinkedDevicesPage extends StatelessWidget {
  const LinkedDevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LinkedDevicesBloc(
        settingRepository: GetIt.instance.get<SettingRepository>(),
      )..add(LinkedDevicesFetchEvent()),
      child: ScaffoldBody(
        child: _LinkedDevicesScaffold(),
      ),
    );
  }
}

class _LinkedDevicesScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
        title: Text('profileJourney_manageProfileScreen_linkedDevice'.tr()),
        centerTitle: false,
        forceMaterialTransparency: true,
      ),
      body: BlocConsumer<LinkedDevicesBloc, LinkedDevicesState>(
        listener: (context, state) {
          if (state is LinkedDevicesErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          if (state is LinkedDevicesResultState) {
            final devices = context.read<LinkedDevicesBloc>().deviceInfoList;
            if (devices.isEmpty) {
              return StateView(
                  title: 'profileJourney_manageProfileScreen_linkedDevice'.tr(),
                  message: 'profileJourney_linkedDeviceScreen_noData'.tr(),
                  action: 'action_try_again'.tr(),
                  onAction: () {
                    context.read<LinkedDevicesBloc>().add(LinkedDevicesFetchEvent());
                  });
            } else {
              return _LinkedDevicesList(devices: devices);
            }
          } else if (state is LinkedDevicesErrorState) {
            return StateView(
              title: 'stateView_message'.tr(),
              message: state.error,
              action: 'tryAgain_button_title'.tr(),
              onAction: () {
                context.read<LinkedDevicesBloc>().add(LinkedDevicesFetchEvent());
              },
            );
          }
          return ProgressView(
            isLoading: state is LinkedDevicesLoadingState,
            child: const SizedBox(),
          );
        },
      ),
    );
  }
}

class _LinkedDevicesList extends StatelessWidget {
  final List<Device> devices;

  const _LinkedDevicesList({required this.devices});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      itemCount: devices.length,
      itemBuilder: (BuildContext context, int index) {
        return _LinkedDevicesCard(
          device: devices[index],
        );
      },
    );
  }
}

class _LinkedDevicesCard extends StatelessWidget {
  final Device device;

  const _LinkedDevicesCard({required this.device});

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
        elevation: 0,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        child: ListTile(
          visualDensity: const VisualDensity(vertical: 1),
          contentPadding: const EdgeInsets.symmetric(horizontal: 8),
          title: Text(
            device.deviceHardware ?? "",
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Theme.of(context).colorScheme.shadow,
                ),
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
            _showLogoutDialog(context, device);
          },
        ));
  }

  Future<void> _showLogoutDialog(BuildContext rootContext, Device device) {
    return showDialog<void>(
      context: rootContext,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'profileJourney_linkedDeviceScreen_removeDevice_title'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          content: Text(
            '${'profileJourney_linkedDeviceScreen_removeDevice_message'.tr()} "${device.deviceHardware}"?',
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle:
                    Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              child: Text('dialog_button_labelCancel'.tr().toUpperCase()),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle:
                    Theme.of(context).textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w600),
              ),
              child: Text('settingsJourney_logoutDialog_title'.tr().toUpperCase()),
              onPressed: () {
                Navigator.of(context).pop();
                if (device.id != null) {
                  rootContext
                      .read<LinkedDevicesBloc>()
                      .add(LinkedDevicesLogoutEvent(device.id ?? ""));
                }
              },
            ),
          ],
        );
      },
    );
  }
}
