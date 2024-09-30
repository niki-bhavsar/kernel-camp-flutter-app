sealed class ManagePersonalPreferenceEvent {}

class SaveUserPreferenceEvent extends ManagePersonalPreferenceEvent {}

class GetUserPreferenceEvent extends ManagePersonalPreferenceEvent {
  final String userId;

  GetUserPreferenceEvent(this.userId);
}
