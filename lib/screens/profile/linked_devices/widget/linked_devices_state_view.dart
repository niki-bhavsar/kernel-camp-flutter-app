import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/widget/error_state_view.dart';

import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../bloc/linked_devices_event.dart';
import '../bloc/linked_devices_state.dart';
import '../linked_devices_bloc.dart';

class LinkedDevicesStateView extends StatelessWidget {
  final LinkedDevicesState state;

  const LinkedDevicesStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is LinkedDevicesLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is LinkedDevicesErrorState) {
      return ErrorStateView(
        message: st.message,
        error: st.error,
        onTryAgain: () {
          context.read<LinkedDevicesBloc>().add(LinkedDevicesFetchEvent());
        },
      );
    }

    return StateView(
      icon: Assets.icNoData,
      title: 'profileJourney_manageProfileScreen_linkedDevice'.tr(),
      message: 'profileJourney_linkedDeviceScreen_noData'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<LinkedDevicesBloc>().add(LinkedDevicesFetchEvent());
      },
    );
  }
}
