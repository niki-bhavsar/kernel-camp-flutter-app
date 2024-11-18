sealed class LinkedDevicesState {}

class LinkedDevicesInitialState extends LinkedDevicesState {}

class LinkedDevicesLoadingState extends LinkedDevicesState {}

class LinkedDevicesResultState extends LinkedDevicesState {}

class LinkedDevicesErrorState extends LinkedDevicesState {
  final String error;
  final bool isAuthError;

  LinkedDevicesErrorState({
    required this.error,
    required this.isAuthError,
  });
}
