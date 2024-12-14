import 'package:kernel_camp/data/service/model/call_result.dart';

sealed class HomeState {}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeResultState extends HomeState {
  final bool isEventData;

  HomeResultState({
    required this.isEventData,
  });
}

class HomeErrorState extends HomeState {
  final String message;
  final ErrorCause? error;

  HomeErrorState({
    required this.message,
    required this.error,
  });

  @override
  String toString() {
    return 'HomeErrorState{message: $message, error: $error}';
  }
}
