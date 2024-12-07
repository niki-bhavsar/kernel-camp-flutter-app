import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'bloc/linked_devices_event.dart';
import 'bloc/linked_devices_state.dart';
import 'linked_devices_bloc.dart';
import 'widget/linked_device_card.dart';
import 'widget/linked_devices_state_view.dart';

class LinkedDevicesPage extends StatelessWidget {
  const LinkedDevicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.linkedDevices.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => LinkedDevicesBloc(
        profileRepository: context.read<ProfileRepository>(),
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
          if (state is LinkedDevicesErrorState && state.error?.isAuthError() == true) {
            context.navigateAndReplace(AppRoute.login);
          }
        },
        builder: (context, state) {
          final devices = context.read<LinkedDevicesBloc>().deviceInfoList;
          if (state is LinkedDevicesResultState && devices.isNotEmpty) {
            return ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: devices.length,
              itemBuilder: (BuildContext context, int index) {
                final device = devices[index];
                return LinkedDevicesCard(
                  device: devices[index],
                  isActive: context.read<LinkedDevicesBloc>().deviceId == device.deviceId,
                );
              },
            );
          } else {
            return LinkedDevicesStateView(state: state);
          }
        },
      ),
    );
  }
}
