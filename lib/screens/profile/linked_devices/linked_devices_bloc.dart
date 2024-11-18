import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/device_list_entity.dart';
import 'package:kernel_camp/data/entity/model/device.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/util/device_info.dart';

import 'bloc/linked_devices_event.dart';
import 'bloc/linked_devices_state.dart';

class LinkedDevicesBloc extends Bloc<LinkedDevicesEvent, LinkedDevicesState> {
  final ProfileRepository profileRepository;
  final List<Device> deviceInfoList = [];
  String deviceId = "";

  LinkedDevicesBloc({
    required this.profileRepository,
  }) : super(LinkedDevicesInitialState()) {
    on<LinkedDevicesFetchEvent>(_handleLinkedDevicesFetchEvent);
    on<LinkedDevicesLogoutEvent>(_handleOtherDeviceLogoutEvent);
  }

  _handleLinkedDevicesFetchEvent(
    LinkedDevicesFetchEvent event,
    Emitter<LinkedDevicesState> emit,
  ) async {
    emit(LinkedDevicesLoadingState());

    deviceId = await DeviceInfo.getId();

    final result = await profileRepository.getLinkedDevices();
    if (result is Failure<DeviceListEntity>) {
      final error = LinkedDevicesErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<DeviceListEntity>) {
      deviceInfoList.clear();
      deviceInfoList.addAll(result.data.deviceList);
      deviceInfoList.sort((a, b) => b.lastAccessTime.compareTo(a.lastAccessTime));
      emit(LinkedDevicesResultState());
    }
  }

  void _handleOtherDeviceLogoutEvent(
    LinkedDevicesLogoutEvent event,
    Emitter<LinkedDevicesState> emit,
  ) async {
    emit(LinkedDevicesLoadingState());
    await profileRepository.logoutLinkedDevices(event.deviceId);
    deviceInfoList.removeWhere((device) => device.id == event.deviceId);
    emit(LinkedDevicesResultState());
  }
}
