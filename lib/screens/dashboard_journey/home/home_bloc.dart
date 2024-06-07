import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/dashboard_entity.dart';
import 'package:kernel_camp/data/entity/model/call_result.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';

import 'bloc/home_event.dart';
import 'bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final DashboardRepository dashboardRepository;

  HomeBloc({required this.dashboardRepository})
      : super(HomeInitialState()) {
    on< HomeFetchEvent>(_handleHomeFetchEvent);
  }

  _handleHomeFetchEvent(
    HomeFetchEvent event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoadingState());

    final result = await dashboardRepository.getDashboardData();

    if (result is Failure<DashboardEntity>) {
      final error = HomeErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<DashboardEntity>) {
      final dashboardData = result.data;
      emit(HomeResultState(dashboardData: dashboardData));
    }
  }
}
