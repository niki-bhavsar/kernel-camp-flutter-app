sealed class ProfileEvent {}

class ProfileFetchEvent extends ProfileEvent {
  final String contactId;

  ProfileFetchEvent({
    required this.contactId,
  });
}
