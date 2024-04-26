import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/entity/model/expertise.dart';

sealed class ProfileState {}

class ProfileInitialState extends ProfileState {}

class ProfileLoadingState extends ProfileState {}

class ProfileResultState extends ProfileState {
  final Contact contact;
  final List<Expertise> expertise;

  ProfileResultState({
    required this.contact,
    required this.expertise,
  });
}

class ProfileErrorState extends ProfileState {
  final String error;

  ProfileErrorState({
    required this.error,
  });
}
