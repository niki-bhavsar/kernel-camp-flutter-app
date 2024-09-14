sealed class AddAlbumsState {}

class AddAlbumsInitialState extends AddAlbumsState {}

class AddAlbumsLoadingState extends AddAlbumsState {}

class AddAlbumsFetchProjectState extends AddAlbumsState {}

class AddAlbumsResultState extends AddAlbumsState {
}

class AddAlbumsErrorState extends AddAlbumsState {
  final String error;
  final bool isAuthError;

  AddAlbumsErrorState({
    required this.error,
    required this.isAuthError,
  });
}
