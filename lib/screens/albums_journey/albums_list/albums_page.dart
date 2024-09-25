import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/env.dart';
import 'package:kernel_camp/data/repository/album_repository.dart';
import 'package:kernel_camp/screens/albums_journey/add_albums/add_albums_page.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:kernel_camp/util/url_launcher_util.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import '../../../app/routes.dart';
import '../../../data/entity/model/album.dart';
import '../../../data/preference/session_pref.dart';
import '../../../util/intl_util.dart';
import '../../../widget/progress.dart';
import '../../../widget/state_view.dart';
import 'albums_bloc.dart';
import 'bloc/albums_event.dart';
import 'bloc/albums_state.dart';

class AlbumsPage extends StatelessWidget {
  const AlbumsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AlbumsBloc(
        albumsRepository: GetIt.instance.get<AlbumRepository>(),
      )..add(AlbumsFetchEvent()),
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
        body: BlocConsumer<AlbumsBloc, AlbumsState>(
          listener: (context, state) {
            if (state is AlbumsErrorState && state.isAuthError) {
              context.navigateAndReplace(AppRoute.login);
            }
          },
          builder: (context, state) {
            if (state is AlbumsResultState) {
              if (state.albums.isEmpty) {
                return StateView(
                    title: 'albumsJourney_albumsScreen_title'.tr(),
                    message: 'albumsJourney_albumsScreen_noData'.tr(),
                    action: 'action_try_again'.tr(),
                    onAction: () {
                      context.read<AlbumsBloc>().add(AlbumsFetchEvent());
                    });
              } else {
                return _AlbumsList(
                  albums: state.albums,
                  albumClick: (album) {
                    _addOrEditAlbum(context, album: album);
                  },
                );
              }
            } else if (state is AlbumsErrorState) {
              return StateView(
                title: 'stateView_message'.tr(),
                message: state.error,
                action: 'tryAgain_button_title'.tr(),
                onAction: () {
                  context.read<AlbumsBloc>().add(AlbumsFetchEvent());
                },
              );
            }
            return ProgressView(
              isLoading: state is AlbumsLoadingState,
              child: const SizedBox(),
            );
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
          builder: (context) => AddEditAlbumPage(album: album),
        ),
      );
      if (context.mounted) {
        context.read<AlbumsBloc>().add(AlbumsFetchEvent());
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
                return _AlbumCard(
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

class _AlbumCard extends StatelessWidget {
  final Album album;
  final VoidCallback? onTap;

  const _AlbumCard({
    required this.album,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            child: Card(
              elevation: 0,
              color: Theme.of(context).colorScheme.onInverseSurface,
              clipBehavior: Clip.hardEdge,
              margin: EdgeInsets.zero,
              child: InkWell(
                onTap: onTap,
                child: SizedBox(
                  width: MediaQuery.of(context).size.width,
                  child: album.coverImage == null
                      ? _defaultImage
                      : _albumCoverImage(album.coverImage ?? ""),
                ),
              ),
            ),
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 4),
              Text(
                album.title ?? "",
                style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                IntlUtil.formatBirthDate(album.startDate) ?? "", //"March 6",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      fontWeight: FontWeight.w400,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _albumCoverImage(String imageUrl) => CachedNetworkImage(
        imageUrl: imageUrl,
        errorWidget: (context, url, error) {
          return _defaultImage;
        },
        placeholder: (c, u) => _defaultImage,
        fit: BoxFit.cover,
      );

  Widget get _defaultImage => Padding(
        padding: const EdgeInsets.all(24.0),
        child: SvgPicture.asset(
          Assets.appLogoRectangle,
        ),
      );
}
