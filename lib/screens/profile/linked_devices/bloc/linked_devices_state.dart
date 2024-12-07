import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class LinkedDevicesState {}

class LinkedDevicesInitialState extends LinkedDevicesState {}

class LinkedDevicesLoadingState extends LinkedDevicesState {}

class LinkedDevicesResultState extends LinkedDevicesState {}

class LinkedDevicesErrorState extends LinkedDevicesState {
  final String message;
  final ErrorCause? error;

  LinkedDevicesErrorState({
    required this.message,
    required this.error,
  });
}
