import 'package:kernel_camp/app/routes.dart';

sealed class SplashState {}

class SplashInitialState extends SplashState {}

class SplashFetchedState extends SplashState {
  final AppRoute route;

  SplashFetchedState({
    required this.route,
  });
}
