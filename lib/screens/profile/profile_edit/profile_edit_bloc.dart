import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/contact_entity.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/data/service/model/call_result.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

import 'bloc/profile_edit_event.dart';
import 'bloc/profile_edit_state.dart';

class ProfileEditBloc extends Bloc<ProfileEditEvent, ProfileEditState> {
  final formKey = GlobalKey<FormState>();

  final firstNameTextController = TextEditingController();
  final lastNameTextController = TextEditingController();
  final phoneTextController = TextEditingController();
  final addressTextController = TextEditingController();

  final emergencyNameTextController = TextEditingController();
  final emergencyRelationTextController = TextEditingController();
  final emergencyPhoneTextController = TextEditingController();

  final phoneMaskFormatter = MaskTextInputFormatter(
    mask: '###-###-####',
    filter: {"#": RegExp(r'[0-9]')},
  );

  String? profileImageUrl;
  String? profileImagePath;

  final ProfileRepository profileRepository;
  final ContactRepository contactRepository;

  ProfileEditBloc({
    required this.profileRepository,
    required this.contactRepository,
  }) : super(ProfileEditInitialState()) {
    on<ProfileEditSubmitEvent>(_handleProfileEditSubmitEvent);
    on<ProfileEditSyncEvent>(_handleProfileEditSyncEvent);
    on<ProfileEditImageUploadEvent>(_handleProfileEditImageUploadEvent);
  }

  _handleProfileEditSyncEvent(
    ProfileEditSyncEvent event,
    Emitter<ProfileEditState> emit,
  ) async {
    emit(ProfileEditLoadingState());

    CallResult<ContactEntity> response = await contactRepository.getProfile();
    if (response is Success<ContactEntity>) {
      Contact? contact = response.data.contact;

      firstNameTextController.text = contact.firstName ?? "";
      lastNameTextController.text = contact.lastName ?? "";
      phoneTextController.text = contact.phone ?? "";
      addressTextController.text = contact.address ?? "";

      emergencyNameTextController.text = contact.emergencyName ?? "";
      emergencyRelationTextController.text = contact.emergencyRelation ?? "";
      emergencyPhoneTextController.text = contact.emergencyPhone ?? "";
      profileImageUrl = contact.image;

      emit(ProfileEditInitialState());
    } else if (response is Failure<ContactEntity>) {
      final error = ProfileEditErrorState(
        error: response.message,
      );
      emit(error);
    }
  }

  _handleProfileEditImageUploadEvent(
    ProfileEditImageUploadEvent event,
    Emitter<ProfileEditState> emit,
  ) async {
    emit(ProfileEditLoadingState());
    final response = await profileRepository.updateProfileImage(event.filePath);
    if (response is Success<BaseEntity>) {
      emit(ProfileEditSuccessState(message: "Profile image updated!"));
    } else if (response is Failure<BaseEntity>) {
      final error = ProfileEditErrorState(
        error: response.message,
      );
      emit(error);
    }
  }

  _handleProfileEditSubmitEvent(
    ProfileEditSubmitEvent event,
    Emitter<ProfileEditState> emit,
  ) async {
    if (formKey.currentState?.validate() != true) return;

    emit(ProfileEditLoadingState());

    final params = <String, dynamic>{};
    params["first_name"] = firstNameTextController.text.trim();
    params["last_name"] = lastNameTextController.text.trim();
    params["phone"] = phoneTextController.text.trim();
    params["address"] = addressTextController.text.trim();

    params["emergency_name"] = emergencyNameTextController.text.trim();
    params["emergency_relation"] = emergencyRelationTextController.text.trim();
    params["emergency_phone"] = emergencyPhoneTextController.text.trim();

    final response = await profileRepository.updateProfile(params);
    if (response is Success<BaseEntity>) {
      emit(ProfileEditSuccessState(message: "Profile updated!"));
    } else if (response is Failure<BaseEntity>) {
      final error = ProfileEditErrorState(
        error: response.message,
      );
      emit(error);
    }
  }
}
