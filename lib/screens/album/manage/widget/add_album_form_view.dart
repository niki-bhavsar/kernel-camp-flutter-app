import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../data/entity/model/album.dart';
import '../../../../util/intl_util.dart';
import '../../../../util/keyboard_util.dart';
import '../../../../util/text_util.dart';
import '../add_albums_bloc.dart';
import '../bloc/add_albums_event.dart';

class AddAlbumsView extends StatefulWidget {
  final Album? album;
  const AddAlbumsView({super.key, required this.album});

  @override
  State<AddAlbumsView> createState() => _AddAlbumsViewState();
}

class _AddAlbumsViewState extends State<AddAlbumsView> {
  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddAlbumsBloc>();
    return Form(
      key: bloc.formKey,
      child: Column(
        mainAxisSize: MainAxisSize.max,
        children: [
          Expanded(
            flex: 1,
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: <Widget>[
                TextFormField(
                  controller: bloc.titleController,
                  decoration: InputDecoration(
                    labelText: 'albumsJourney_addAlbums_albumTitle'.tr(),
                  ),
                  onChanged: (String? value) {
                    bloc.titleController.text = value ?? "";
                  },
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _titleValidator,
                ),
                const SizedBox(
                  height: 20,
                ),
                Row(
                  children: <Widget>[
                    Expanded(
                      flex: 1,
                      child: TextFormField(
                        controller: bloc.startDatePickerController,
                        decoration: InputDecoration(
                          labelText: 'albumsJourney_addAlbums_startDate'.tr(),
                        ),
                        onSaved: (String? value) {},
                        style: Theme.of(context).textTheme.titleMedium,
                        textInputAction: TextInputAction.next,
                        autovalidateMode: bloc.autoValidateMode,
                        validator: _startDateValidator,
                        onTap: () {
                          openDatePicker(context, true);
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: TextFormField(
                        controller: bloc.endDatePickerController,
                        decoration: InputDecoration(
                          labelText: 'albumsJourney_addAlbums_endDate'.tr(),
                        ),
                        onSaved: (String? value) {},
                        style: Theme.of(context).textTheme.titleMedium,
                        textInputAction: TextInputAction.next,
                        autovalidateMode: bloc.autoValidateMode,
                        validator: _endDateValidator,
                        onTap: () {
                          openDatePicker(context, false);
                        },
                      ),
                    )
                  ],
                ),
                // ),
                const SizedBox(
                  height: 20,
                ),

                TextFormField(
                  controller: bloc.linkController,
                  decoration: InputDecoration(
                    labelText: 'albumsJourney_addAlbums_link'.tr(),
                  ),
                  onChanged: (String? value) {
                    bloc.linkController.text = value ?? "";
                  },
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _linkValidator,
                ),
                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  controller: bloc.coverImageController,
                  decoration: InputDecoration(
                    labelText: 'albumsJourney_addAlbums_coverImage'.tr(),
                  ),
                  onChanged: (String? value) {
                    bloc.coverImageController.text = value ?? "";
                  },
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _coverImageValidator,
                ),
                const SizedBox(
                  height: 20,
                ),

                TextFormField(
                  controller: bloc.venueNameController,
                  decoration: InputDecoration(
                    labelText: 'albumsJourney_addAlbums_venueName'.tr(),
                  ),
                  onChanged: (String? value) {
                    bloc.venueNameController.text = value ?? "";
                  },
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _venueNameValidator,
                ),
                const SizedBox(
                  height: 20,
                ),

                TextFormField(
                  controller: bloc.venueLocationController,
                  decoration: InputDecoration(
                    labelText: 'albumsJourney_addAlbums_venueLocation'.tr(),
                  ),
                  onChanged: (String? value) {
                    bloc.venueLocationController.text = value ?? "";
                  },
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.next,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _venueLocationValidator,
                ),
                const SizedBox(
                  height: 20,
                ),

                TextFormField(
                  controller: bloc.descController,
                  decoration: InputDecoration(
                    labelText: 'albumsJourney_addAlbums_description'.tr(),
                  ),
                  onChanged: (String? value) {
                    bloc.descController.text = value ?? "";
                  },
                  maxLines: 5,
                  minLines: 3,
                  style: Theme.of(context).textTheme.titleMedium,
                  textInputAction: TextInputAction.done,
                  autovalidateMode: bloc.autoValidateMode,
                  validator: _descriptionValidator,
                ),
                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
          // if(widget.album == null)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            child: FilledButton(
              onPressed: () {
                KeyboardUtil.hideKeyboard(context);
                if (widget.album == null) {
                  context.read<AddAlbumsBloc>().add(AddAlbumsEntryEvent(
                      title: bloc.titleController.text,
                      startDate: bloc.startDatePickerController.text,
                      endDate: bloc.endDatePickerController.text,
                      description: bloc.descController.text,
                      coverImage: bloc.coverImageController.text,
                      venueName: bloc.venueNameController.text,
                      venueLocation: bloc.venueLocationController.text,
                      link: bloc.linkController.text));
                } else {
                  context.read<AddAlbumsBloc>().add(UpdateAlbumsEntryEvent(
                      title: bloc.titleController.text,
                      startDate: bloc.startDatePickerController.text,
                      endDate: bloc.endDatePickerController.text,
                      description: bloc.descController.text,
                      coverImage: bloc.coverImageController.text,
                      venueName: bloc.venueNameController.text,
                      venueLocation: bloc.venueLocationController.text,
                      link: bloc.linkController.text,
                      albumId: bloc.albumId ?? ""));
                }
              },
              child: Text('filter_submit_button_title'.tr().toUpperCase()),
            ),
          ),
          const SizedBox(
            height: 24,
          ),
        ],
      ),
    );
  }

  void openDatePicker(BuildContext context, bool isStartDate) {
    var bloc = context.read<AddAlbumsBloc>();
    showDatePicker(
      context: context,
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
    ).then((pickedDate) {
      if (pickedDate == null) {
        return;
      }
      if (isStartDate) {
        bloc.startDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      } else {
        bloc.endDatePickerController.text = IntlUtil.convertDateToSting(pickedDate) ?? "";
      }
    });
  }

  String? _titleValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'albumsJourney_addAlbums_titleValidation'.tr();
    }
    return null;
  }

  String? _startDateValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'albumsJourney_addAlbums_startDateValidation'.tr();
    }
    return null;
  }

  String? _endDateValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'albumsJourney_addAlbums_endDateValidation'.tr();
    }
    return null;
  }

  String? _linkValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'albumsJourney_addAlbums_linkValidation'.tr();
    } else if (!TextUtil.isValidUrl(text)) {
      return 'albumsJourney_addAlbums_linkValidation_errorInvalidUrl'.tr();
    }
    return null;
  }

  String? _coverImageValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'albumsJourney_addAlbums_coverImageValidation'.tr();
    } else if (!TextUtil.isValidUrl(text)) {
      return 'albumsJourney_addAlbums_coverImageValidation_errorInvalidUrl'.tr();
    }
    return null;
  }

  String? _venueNameValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'albumsJourney_addAlbums_venueNameValidation'.tr();
    }
    return null;
  }

  String? _venueLocationValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'albumsJourney_addAlbums_venueLocationValidation'.tr();
    }
    return null;
  }

  String? _descriptionValidator(String? text) {
    if (TextUtil.isBlank(text)) {
      return 'albumsJourney_addAlbums_descriptionValidation'.tr();
    }
    return null;
  }
}
