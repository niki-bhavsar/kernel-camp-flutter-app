sealed class LinkedDevicesEvent {}

class LinkedDevicesFetchEvent extends LinkedDevicesEvent {}

class LinkedDevicesLogoutEvent extends LinkedDevicesEvent {
  final String deviceId;

  LinkedDevicesLogoutEvent(this.deviceId);
}
