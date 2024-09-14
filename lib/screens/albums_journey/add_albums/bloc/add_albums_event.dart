sealed class AddAlbumsEvent {}


class AddAlbumsEntryEvent extends AddAlbumsEvent {
  final String title;
  final String startDate;
  final String endDate;
  final String description;
  final String coverImage;
  final String venueName;
  final String venueLocation;
  final String link;

  AddAlbumsEntryEvent({
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.description,
    required this.coverImage,
    required this.venueName,
    required this.venueLocation,
    required this.link,

      });
}

class UpdateAlbumsEntryEvent extends AddAlbumsEvent {
  final String albumId;
  final String title;
  final String startDate;
  final String endDate;
  final String description;
  final String coverImage;
  final String venueName;
  final String venueLocation;
  final String link;

  UpdateAlbumsEntryEvent({
    required this.albumId,
    required this.title,
    required this.startDate,
    required this.endDate,
    required this.description,
    required this.coverImage,
    required this.venueName,
    required this.venueLocation,
    required this.link,

});
}
class DeleteAlbumsEntryEvent extends AddAlbumsEvent {
  final String albumId;


  DeleteAlbumsEntryEvent({
    required this.albumId,

  });
}


