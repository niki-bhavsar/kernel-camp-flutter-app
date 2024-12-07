import 'package:kernel_camp/data/entity/model/album.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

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
  final String message;
  final ErrorCause? error;

  AlbumErrorState({
    required this.message,
    required this.error,
  });
}
