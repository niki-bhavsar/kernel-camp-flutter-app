import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/device.dart';
import 'package:kernel_camp/screens/profile_journey/linked_devices/widget/linked_device_card.dart';
import 'package:kernel_camp/screens/profile_journey/linked_devices/widget/linked_devices_state_view.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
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
          final devices = context.read<LinkedDevicesBloc>().deviceInfoList;
          if (state is LinkedDevicesResultState && devices.isNotEmpty) {
            return _LinkedDevicesList(devices: devices);
          } else {
            return LinkedDevicesStateView(state: state);
          }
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
        return LinkedDevicesCard(
          device: devices[index],
        );
      },
    );
  }
}
