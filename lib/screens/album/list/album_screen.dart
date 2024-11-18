import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/album.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/repository/album_repository.dart';
import 'package:kernel_camp/firebase/analytics.dart';
import 'package:kernel_camp/screens/album/manage/album_manage_screen.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'album_bloc.dart';
import 'bloc/album_state.dart';
import 'widget/album_card.dart';
import 'widget/album_state_view.dart';

class AlbumScreen extends StatelessWidget {
  const AlbumScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Log analytics screen view
    AnalyticsScreen.album.logScreenView();

    // UI Widgets
    return BlocProvider(
      create: (_) => AlbumBloc(
        albumsRepository: context.read<AlbumRepository>(),
      )..fetchAlbums(),
      child: _AlbumsScaffold(),
    );
  }
}

class _AlbumsScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('albumsJourney_albumsScreen_title'.tr()),
          centerTitle: false,
          forceMaterialTransparency: true,
          automaticallyImplyLeading: false,
        ),
        body: BlocConsumer<AlbumBloc, AlbumState>(
          listener: (context, state) {
            if (state is AlbumErrorState && state.isAuthError) {
              context.navigateAndReplace(AppRoute.login);
            }
          },
          builder: (context, state) {
            if (state is AlbumResultState && state.albums.isNotEmpty) {
              return _AlbumsList(
                albums: state.albums,
                albumClick: (album) {
                  _addOrEditAlbum(context, album: album);
                },
              );
            } else {
              return AlbumStateView(state: state);
            }
          },
        ),
        floatingActionButton: _addAlbumButton(context),
      ),
    );
  }

  Widget? _addAlbumButton(BuildContext context) {
    if (!_hasModifyAccess()) return null;
    return FloatingActionButton(
      onPressed: () async {
        _addOrEditAlbum(context);
      },
      child: Icon(
        Icons.add,
        color: Theme.of(context).colorScheme.surface,
      ),
    );
  }

  bool _hasModifyAccess() {
    final sessionPref = GetIt.instance.get<SessionPref>();
    String userId = sessionPref.getUserId();
    return Environment.privilegeAlbumAccess.contains(userId);
  }

  _addOrEditAlbum(BuildContext context, {Album? album}) async {
    if (_hasModifyAccess()) {
      await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => AlbumManageScreen(album: album),
        ),
      );
      if (context.mounted) {
        context.read<AlbumBloc>().fetchAlbums();
      }
    } else {
      UrlLauncherUtil.openUrl(album?.link ?? "");
    }
  }
}

class _AlbumsList extends StatelessWidget {
  final Map<int, List<Album>> albums;
  final ValueChanged<Album> albumClick;

  const _AlbumsList({
    required this.albums,
    required this.albumClick,
  });

  int getCrossAxisCount(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;
    if (deviceWidth < 600) return 2;
    return (deviceWidth / 300).toInt();
  }

  @override
  Widget build(BuildContext context) {
    Analytics.instance.logScreenView("Albums", "albums");
    var keys = albums.keys.toList();
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: albums.keys.length,
      itemBuilder: (BuildContext context, int index) {
        int year = keys[index];
        final List<Album> yearAlbums = albums[keys[index]] ?? [];
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              year.toString(),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                childAspectRatio: 6 / 5,
                crossAxisCount: getCrossAxisCount(context),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: yearAlbums.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                Album album = yearAlbums[index];
                return AlbumCard(
                  album: album,
                  onTap: () {
                    albumClick.call(album);
                  },
                );
              },
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }
}
