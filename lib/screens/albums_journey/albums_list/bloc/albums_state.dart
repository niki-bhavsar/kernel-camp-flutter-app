import 'package:kernel_camp/data/entity/model/album.dart';

sealed class AlbumsState {}

class AlbumsInitialState extends AlbumsState {}

class AlbumsLoadingState extends AlbumsState {}

class AlbumsResultState extends AlbumsState {
  final Map<int, List<Album>> albums;

  AlbumsResultState({
    required this.albums,
  });
}

class AlbumsErrorState extends AlbumsState {
  final String error;
  final bool isAuthError;

  AlbumsErrorState({
    required this.error,
    required this.isAuthError,
  });
}
