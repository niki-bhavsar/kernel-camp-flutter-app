
import 'package:kernel_camp/data/entity/albums_list_entity.dart';
import '../entity/add_album_entity.dart';
import '../service/albums_service.dart';
import '../service/model/call_result.dart';

abstract interface class AlbumsRepository {
  Future<CallResult<AlbumsListEntity>> getAlbums();

  Future<CallResult<AddAlbumEntity>> addAlbumsEntry(
      String title,
      String startDate,
      String endDate,
      String description,
      String coverImage,
      String venueName,
      String venueLocation,
      String link
      );

  Future<CallResult<AddAlbumEntity>> updateAlbumsEntry(
      String albumId,
      String title,
      String startDate,
      String endDate,
      String description,
      String coverImage,
      String venueName,
      String venueLocation,
      String link
      );

  Future<CallResult<AddAlbumEntity>> deleteAlbumsEntry(String albumId);
}


base class AlbumsRepositoryImpl implements AlbumsRepository {
  final AlbumsServices albumsServices;

  AlbumsRepositoryImpl(this.albumsServices);

  @override
  Future<CallResult<AlbumsListEntity>> getAlbums() async {
    return await albumsServices.getAlbums();
  }

  @override
  Future<CallResult<AddAlbumEntity>> addAlbumsEntry(
      String title,
      String startDate,
      String endDate,
      String description,
      String coverImage,
      String venueName,
      String venueLocation,
      String link) async {
    return await albumsServices.addAlbumsEntry(
        title, startDate, endDate, description, coverImage, venueName, venueLocation, link
    );
  }

  @override
  Future<CallResult<AddAlbumEntity>> updateAlbumsEntry(
      String albumId,
      String title,
      String startDate,
      String endDate,
      String description,
      String coverImage,
      String venueName,
      String venueLocation,
      String link) async {
    return await albumsServices.updateAlbumsEntry(
        albumId, title, startDate, endDate, description, coverImage, venueName, venueLocation, link
    );
  }

  @override
  Future<CallResult<AddAlbumEntity>> deleteAlbumsEntry(
      String albumId,
      ) async {
    return await albumsServices.deleteAlbumsEntry(albumId);
  }
}
