import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/album.dart';
import 'package:kernel_camp/data/repository/album_repository.dart';
import 'package:kernel_camp/extension/buid_context_extension.dart';
import 'package:kernel_camp/screens/albums_journey/add_albums/widget/add_album_form_view.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/keyboard_util.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';
import 'add_albums_bloc.dart';
import 'bloc/add_albums_event.dart';
import 'bloc/add_albums_state.dart';

class AddEditAlbumPage extends StatelessWidget {
  final Album? album;

  const AddEditAlbumPage({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AddAlbumsBloc(
        albumsRepository: GetIt.instance.get<AlbumRepository>(),
      ),
      child: ScaffoldBody(
        child: AddAlbumsPage(album: album),
      ),
    );
  }
}

class AddAlbumsPage extends StatelessWidget {
  final Album? album;

  const AddAlbumsPage({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    var bloc = context.read<AddAlbumsBloc>();
    if (album != null) {
      bloc.albumId = album?.albumId ?? "";
      bloc.titleController.text = album?.title ?? "";
      bloc.startDatePickerController.text = IntlUtil.convertDateToSting(album?.startDate) ?? "";
      bloc.endDatePickerController.text = IntlUtil.convertDateToSting(album?.endDate) ?? "";
      bloc.linkController.text = album?.link ?? "";
      bloc.coverImageController.text = album?.coverImage ?? "";
      bloc.venueNameController.text = album?.venueName ?? "";
      bloc.venueLocationController.text = album?.venueLocation ?? "";
      bloc.descController.text = album?.description ?? "";
    }
    return Scaffold(
      backgroundColor: Colors.transparent,
      appBar: AppBar(
          title: Text(album != null
              ? 'albumsJourney_editAlbums_title'.tr()
              : 'albumsJourney_addAlbums_title'.tr()),
          centerTitle: false,
          forceMaterialTransparency: true,
          actions: [
            if (album != null)
              IconButton(
                onPressed: () async {
                  UrlLauncherUtil.openUrl(album?.link ?? "");
                },
                icon: SvgPicture.asset(Assets.icLink,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      Theme.of(context).colorScheme.primary,
                      BlendMode.srcIn,
                    )),
              ),
            if (album != null)
              IconButton(
                onPressed: () {
                  KeyboardUtil.hideKeyboard(context);
                  _showDeleteAlbumDialog(context, album?.albumId ?? "");
                },
                icon: SvgPicture.asset(
                  Assets.icDeleteAlbum,
                  width: 24,
                  height: 24,
                  colorFilter: const ColorFilter.mode(Colors.red, BlendMode.srcIn),
                ),
              ),
          ]),
      body: BlocConsumer<AddAlbumsBloc, AddAlbumsState>(
        listener: (context, state) {
          if (state is AddAlbumsResultState && state.isDeleteAlbum == false) {
            context.showSnackBar(album == null
                ? 'albumsJourney_addAlbums_successMessage'.tr()
                : 'albumsJourney_editAlbums_successMessage'.tr());
            Timer(const Duration(seconds: 1), () {
              Navigator.of(context).pop();
            });
          } else if (state is AddAlbumsResultState && state.isDeleteAlbum == true) {
            context.showSnackBar('albumsJourney_deleteAlbums_successMessage'.tr());
            Timer(const Duration(seconds: 1), () {
              Navigator.of(context).pop();
            });
          } else if (state is AddAlbumsErrorState && state.isAuthError) {
            context.navigateAndReplace(AppRoute.login);
          }
          if (state is AddAlbumsErrorState && !state.isAuthError) {
            context.showSnackBar(state.error);
          }
        },
        builder: (context, state) {
          return ProgressView(
              isLoading: state is AddAlbumsLoadingState,
              child: AddAlbumsView(
                album: album,
              ));
        },
      ),
    );
  }

  Future<void> _showDeleteAlbumDialog(BuildContext rootContext, String albumId) {
    return showDialog<void>(
      context: rootContext,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(
            'albumsJourney_deleteDialog_title'.tr(),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          content: Text(
            'albumsJourney_deleteDialog_message'.tr(),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: Text('dialog_button_labelCancel'.tr().toUpperCase()),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(
                textStyle: Theme.of(context).textTheme.labelLarge,
              ),
              child: Text('dialog_button_labelOK'.tr().toUpperCase()),
              onPressed: () {
                Navigator.of(context).pop();
                rootContext.read<AddAlbumsBloc>().add(DeleteAlbumsEntryEvent(albumId: albumId));
              },
            ),
          ],
        );
      },
    );
  }
}
