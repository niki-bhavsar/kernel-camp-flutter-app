import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/album.dart';
import 'package:kernel_camp/data/repository/album_repository.dart';
import 'package:kernel_camp/extension/build_context_extension.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/util/intl_util.dart';
import 'package:kernel_camp/util/keyboard_util.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/app_dialog.dart';
import 'package:kernel_camp/widget/app_icon_button.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'add_albums_bloc.dart';
import 'bloc/add_albums_event.dart';
import 'bloc/add_albums_state.dart';
import 'widget/add_album_form_view.dart';

class AlbumManageScreen extends StatelessWidget {
  final Album? album;

  const AlbumManageScreen({super.key, required this.album});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.albumManage.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => AddAlbumsBloc(
        albumsRepository: context.read<AlbumRepository>(),
      ),
      child: ScaffoldBody(
        child: _AlbumManageScaffold(album: album),
      ),
    );
  }
}

class _AlbumManageScaffold extends StatelessWidget {
  final Album? album;

  const _AlbumManageScaffold({required this.album});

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
              AppIconButton(
                icon: Icons.link,
                onPressed: () {
                  UrlLauncherUtil.openUrl(album?.link ?? "");
                },
              ),
            if (album != null)
              AppIconButton(
                icon: Icons.delete_outline_rounded,
                onPressed: () {
                  KeyboardUtil.hideKeyboard(context);
                  _showDeleteAlbumDialog(context, album?.albumId ?? "");
                },
                color: Colors.red,
              ),
            SizedBox(width: 16),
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
    return AppDialog(
      title: 'albumsJourney_deleteDialog_title'.tr(),
      message: 'albumsJourney_deleteDialog_message'.tr(),
      positiveText: 'dialog_button_labelOK'.tr().toUpperCase(),
      negativeText: 'dialog_button_labelCancel'.tr().toUpperCase(),
      onPositiveClick: () {
        rootContext.read<AddAlbumsBloc>().add(DeleteAlbumsEntryEvent(albumId: albumId));
      },
    ).show(rootContext);
  }
}
