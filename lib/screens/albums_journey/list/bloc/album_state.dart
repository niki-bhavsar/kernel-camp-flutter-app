import 'package:kernel_camp/data/entity/model/album.dart';

sealed class AlbumState {}

class AlbumInitialState extends AlbumState {}

class AlbumLoadingState extends AlbumState {}

class AlbumResultState extends AlbumState {
  final Map<int, List<Album>> albums;

  AlbumResultState({
    required this.albums,
  });
}

class AlbumErrorState extends AlbumState {
  final String error;
  final bool isAuthError;

  AlbumErrorState({
    required this.error,
    required this.isAuthError,
  });
}
