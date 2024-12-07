import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/base_entity.dart';
import 'package:kernel_camp/data/repository/album_repository.dart';

import '../../../data/service/model/call_result.dart';
import 'bloc/add_albums_event.dart';
import 'bloc/add_albums_state.dart';

class AddAlbumsBloc extends Bloc<AddAlbumsEvent, AddAlbumsState> {
  final AlbumRepository albumsRepository;

  final formKey = GlobalKey<FormState>();
  String? albumId;
  TextEditingController titleController = TextEditingController();
  TextEditingController startDatePickerController = TextEditingController();
  TextEditingController endDatePickerController = TextEditingController();
  TextEditingController linkController = TextEditingController();
  TextEditingController coverImageController = TextEditingController();
  TextEditingController venueNameController = TextEditingController();
  TextEditingController venueLocationController = TextEditingController();
  TextEditingController descController = TextEditingController();

  AutovalidateMode autoValidateMode = AutovalidateMode.disabled;

  AddAlbumsBloc({required this.albumsRepository}) : super(AddAlbumsInitialState()) {
    on<AddAlbumsEntryEvent>(_handleAddAlbumsEntryEvent);
    on<UpdateAlbumsEntryEvent>(_handleUpdateAlbumsEntryEvent);
    on<DeleteAlbumsEntryEvent>(_handleDeleteAlbumsEntryEvent);
  }

  _handleAddAlbumsEntryEvent(
    AddAlbumsEntryEvent event,
    Emitter<AddAlbumsState> emit,
  ) async {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {
      emit(AddAlbumsLoadingState());

      final result = await albumsRepository.addOrUpdateAlbum(
        event.title,
        event.startDate,
        event.endDate,
        event.description,
        event.coverImage,
        event.venueName,
        event.venueLocation,
        event.link,
      );
      if (result is Success<BaseEntity>) {
        titleController.clear();
        startDatePickerController.clear();
        endDatePickerController.clear();
        linkController.clear();
        coverImageController.clear();
        venueNameController.clear();
        venueLocationController.clear();
        descController.clear();

        autoValidateMode = AutovalidateMode.disabled;

        emit(AddAlbumsResultState(isDeleteAlbum: false));
      } else if (result is Failure<BaseEntity>) {
        final error = AddAlbumsErrorState(
          error: result.message,
          isAuthError: result.isAuthError(),
        );
        emit(error);
      }
    } else {
      autoValidateMode = AutovalidateMode.always;
    }
  }

  _handleUpdateAlbumsEntryEvent(
    UpdateAlbumsEntryEvent event,
    Emitter<AddAlbumsState> emit,
  ) async {
    final isValidForm = formKey.currentState?.validate() ?? false;
    if (isValidForm) {
      emit(AddAlbumsLoadingState());

      final result = await albumsRepository.addOrUpdateAlbum(
        albumId: event.albumId,
        event.title,
        event.startDate,
        event.endDate,
        event.description,
        event.coverImage,
        event.venueName,
        event.venueLocation,
        event.link,
      );
      if (result is Success<BaseEntity>) {
        titleController.clear();
        startDatePickerController.clear();
        endDatePickerController.clear();
        linkController.clear();
        coverImageController.clear();
        venueNameController.clear();
        venueLocationController.clear();
        descController.clear();

        autoValidateMode = AutovalidateMode.disabled;

        emit(AddAlbumsResultState(isDeleteAlbum: false));
      } else if (result is Failure<BaseEntity>) {
        final error = AddAlbumsErrorState(
          error: result.message,
          isAuthError: result.isAuthError(),
        );
        emit(error);
      }
    } else {
      autoValidateMode = AutovalidateMode.always;
    }
  }

  _handleDeleteAlbumsEntryEvent(
    DeleteAlbumsEntryEvent event,
    Emitter<AddAlbumsState> emit,
  ) async {
    emit(AddAlbumsLoadingState());

    final result = await albumsRepository.deleteAlbum(event.albumId);
    if (result is Success<BaseEntity>) {
      emit(AddAlbumsResultState(isDeleteAlbum: true));
    } else if (result is Failure<BaseEntity>) {
      final error = AddAlbumsErrorState(
        error: result.message,
        isAuthError: result.isAuthError(),
      );
      emit(error);
    }
  }
}
