import 'package:kernel_camp/data/entity/albums_list_entity.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/service/album_service.dart';

import '../service/model/call_result.dart';

abstract interface class AlbumRepository {
  Future<CallResult<AlbumsListEntity>> getAlbums();

  Future<CallResult<BaseEntity>> addOrUpdateAlbum(
    String title,
    String startDate,
    String endDate,
    String description,
    String coverImage,
    String venueName,
    String venueLocation,
    String link, {
    String? albumId,
  });

  Future<CallResult<BaseEntity>> deleteAlbum(String albumId);
}

base class AlbumRepositoryImpl implements AlbumRepository {
  final AlbumServices albumsServices;

  AlbumRepositoryImpl(this.albumsServices);

  @override
  Future<CallResult<AlbumsListEntity>> getAlbums() {
    return albumsServices.getAlbums();
  }

  @override
  Future<CallResult<BaseEntity>> addOrUpdateAlbum(
    String title,
    String startDate,
    String endDate,
    String description,
    String coverImage,
    String venueName,
    String venueLocation,
    String link, {
    String? albumId,
  }) {
    return albumsServices.addOrUpdateAlbum(
      albumId: albumId,
      title,
      startDate,
      endDate,
      description,
      coverImage,
      venueName,
      venueLocation,
      link,
    );
  }

  @override
  Future<CallResult<BaseEntity>> deleteAlbum(String albumId) {
    return albumsServices.deleteAlbum(albumId);
  }
}
