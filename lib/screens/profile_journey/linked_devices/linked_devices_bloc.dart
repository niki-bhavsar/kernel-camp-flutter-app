import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/device_list_entity.dart';
import 'package:kernel_camp/data/entity/model/device.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'bloc/linked_devices_event.dart';
import 'bloc/linked_devices_state.dart';

class LinkedDevicesBloc extends Bloc<LinkedDevicesEvent, LinkedDevicesState> {
  final SettingRepository settingRepository;
  final List<Device> deviceInfoList = [];

  LinkedDevicesBloc({
    required this.settingRepository,
  }) : super(LinkedDevicesInitialState()) {
    on<LinkedDevicesFetchEvent>(_handleLinkedDevicesFetchEvent);
    on<LinkedDevicesLogoutEvent>(_handleOtherDeviceLogoutEvent);
  }

  _handleLinkedDevicesFetchEvent(
    LinkedDevicesFetchEvent event,
    Emitter<LinkedDevicesState> emit,
  ) async {
    emit(LinkedDevicesLoadingState());

    final result = await settingRepository.getLinkedDevices();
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
    await settingRepository.logoutLinkedDevices(event.deviceId);
    deviceInfoList.removeWhere((device) => device.id == event.deviceId);
    emit(LinkedDevicesResultState());
  }
}
