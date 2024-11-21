import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/albums_list_entity.dart';
import 'package:kernel_camp/data/repository/album_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'bloc/album_state.dart';

class AlbumBloc extends Cubit<AlbumState> {
  final AlbumRepository albumsRepository;

  AlbumBloc({required this.albumsRepository}) : super(AlbumInitialState());

  fetchAlbums() async {
    emit(AlbumLoadingState());

    final result = await albumsRepository.getAlbums();

    if (result is Failure<AlbumsListEntity>) {
      final error = AlbumErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<AlbumsListEntity>) {
      result.data.albumList.sort((a, b) => b.startDate.compareTo(a.startDate));
      final albums = groupBy(result.data.albumList, (album) => album.startDate.year);
      if (!isClosed) emit(AlbumResultState(albums: albums));
    }
  }
}
