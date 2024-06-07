import 'package:kernel_camp/data/entity/dashboard_entity.dart';

sealed class HomeState {}

class HomeInitialState extends HomeState {}

class HomeLoadingState extends HomeState {}

class HomeResultState extends HomeState {
  final DashboardEntity dashboardData;

  HomeResultState({
    required this.dashboardData,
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


