import 'package:collection/collection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/albums_list_entity.dart';
import 'package:kernel_camp/data/repository/album_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';

import 'bloc/albums_event.dart';
import 'bloc/albums_state.dart';

class AlbumsBloc extends Bloc<AlbumsEvent, AlbumsState> {
  final AlbumRepository albumsRepository;

  AlbumsBloc({required this.albumsRepository}) : super(AlbumsInitialState()) {
    on<AlbumsFetchEvent>(_handleAlbumsFetchEvent);
  }

  _handleAlbumsFetchEvent(
    AlbumsFetchEvent event,
    Emitter<AlbumsState> emit,
  ) async {
    emit(AlbumsLoadingState());

    final result = await albumsRepository.getAlbums();

    if (result is Failure<AlbumsListEntity>) {
      final error = AlbumsErrorState(
        error: result.cause,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    } else if (result is Success<AlbumsListEntity>) {
      result.data.albumList.sort((a, b) => b.startDate.compareTo(a.startDate));
      final albums = groupBy(result.data.albumList, (album) => album.startDate.year);
      emit(AlbumsResultState(albums: albums));
    }
  }
}
