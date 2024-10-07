sealed class ProfileEditEvent {}

class ProfileEditSubmitEvent extends ProfileEditEvent {}

class ProfileEditImageUploadEvent extends ProfileEditEvent {
  String filePath;

  ProfileEditImageUploadEvent({
    required this.filePath,
  });
}

class ProfileEditSyncEvent extends ProfileEditEvent {}
