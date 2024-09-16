sealed class AddAlbumsState {}

class AddAlbumsInitialState extends AddAlbumsState {}

class AddAlbumsLoadingState extends AddAlbumsState {}

class AddAlbumsFetchProjectState extends AddAlbumsState {}

class AddAlbumsResultState extends AddAlbumsState {
  final bool isDeleteAlbum;
  AddAlbumsResultState({
    required this.isDeleteAlbum,
  });
}

class AddAlbumsErrorState extends AddAlbumsState {
  final String error;
  final bool isAuthError;

  AddAlbumsErrorState({
    required this.error,
    required this.isAuthError,
  });
}
