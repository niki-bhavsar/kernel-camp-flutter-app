
sealed class HomeState {}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeResultState extends HomeState {
  final bool iseventData;

  HomeResultState({
    required this.iseventData,
  });
}

class HomeErrorState extends HomeState {
  final String error;
  final bool isAuthError;

  HomeErrorState({
    required this.error,
    required this.isAuthError,
  });
}


