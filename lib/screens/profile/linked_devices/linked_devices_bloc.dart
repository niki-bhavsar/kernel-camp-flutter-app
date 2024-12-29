import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/device_list_entity.dart';
import 'package:kernel_camp/data/entity/model/device.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:kernel_camp/firebase/firebase_constant.dart';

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

    deviceId = await FirebaseConstant.getId();

    final result = await profileRepository.getLinkedDevices();
    if (result is Failure<DeviceListEntity>) {
      final error = LinkedDevicesErrorState(
        message: result.message,
        error: result.error,
      );
      emit(error);
    } else if (result is Success<DeviceListEntity>) {
      deviceInfoList.clear();
      deviceInfoList.addAll(result.data.deviceList);
      deviceInfoList.sort((a, b) {
        var lastAccessTimeA = a.lastAccessTime;
        var lastAccessTimeB = b.lastAccessTime;
        if (lastAccessTimeA == null || lastAccessTimeB == null) return 0;
        return lastAccessTimeB.compareTo(lastAccessTimeA);
      });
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
