import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/screens/albums_journey/add_albums/add_albums_page.dart';
import 'package:kernel_camp/theme/assets.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../app/routes.dart';
import '../../../data/entity/model/album.dart';
import '../../../data/preference/session_pref.dart';
import '../../../data/repository/albums_repository.dart';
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
        albumsRepository: GetIt.instance.get<AlbumsRepository>(),
      )..add(AlbumsFetchEvent()),
      child: _AlbumsScaffold(),
    );
  }
}

class _AlbumsScaffold extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text('albumsJourney_albumsScreen_title'.tr()),
          centerTitle: false,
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
                );
              } else {
                return _AlbumsList(
                  albumsYear: state.albums,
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
        floatingActionButton: _addAlbumButton(context));
  }
}

Widget _addAlbumButton(BuildContext context) {
  final sessionPref = GetIt.instance.get<SessionPref>();
  String userId = sessionPref.getUserId();
  if (userId == "433" || userId == "161" || userId == "49" || userId == "431") {
    return FloatingActionButton(
      onPressed: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AddEditAlbumPage(
              album: null,
            ),
          ),
        );
        if (context.mounted) {
          context.read<AlbumsBloc>().add(AlbumsFetchEvent());
        }
      },
      child: Icon(
        Icons.add,
        color: Theme.of(context).colorScheme.surface,
      ),
    );
  } else {
    return Container();
  }
}

class _AlbumsList extends StatelessWidget {
  final List<AlbumYear> albumsYear;
  const _AlbumsList({required this.albumsYear});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: albumsYear.length,
      itemBuilder: (BuildContext context, int index) {
        final List<Album> albums = albumsYear[index].album;
        return Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(albumsYear[index].year ?? "",
                style:
                    Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600)),
            GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8.0,
                mainAxisSpacing: 8.0,
              ),
              itemCount: albums.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return _AlbumCard(
                  album: albums[index],
                  onTap: () async {
                    final sessionPref = GetIt.instance.get<SessionPref>();
                    String userId = sessionPref.getUserId();
                    if (userId == "433" || userId == "161" || userId == "49" || userId == "431") {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AddEditAlbumPage(album: albums[index]),
                        ),
                      );
                      if (context.mounted) {
                        context.read<AlbumsBloc>().add(AlbumsFetchEvent());
                      }
                    } else {
                      final Uri url = Uri.parse(albums[index].link ?? "");
                      if (!await launchUrl(url)) {
                        throw Exception('Could not launch $url');
                      }
                    }
                  },
                );
              },
            ),
            const Divider(height: 1),
            const SizedBox(
              height: 10,
            )
          ],
        );
      },
    );
  }
}

class _AlbumCard extends StatelessWidget {
  final Album album;
  final VoidCallback? onTap;

  const _AlbumCard({required this.album, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 1,
              clipBehavior: Clip.hardEdge,
              child: SizedBox(
                width: MediaQuery.of(context).size.width,
                height: 110,
                child: album.coverImage == null
                    ? _defaultImage
                    : _albumCoverImage(album.coverImage ?? ""),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    album.title ?? "",
                    style: Theme.of(context)
                        .textTheme
                        .titleMedium
                        ?.copyWith(fontWeight: FontWeight.w400),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(IntlUtil.formatBirthDate(album.startDate) ?? "", //"March 6",
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w400)),
                ],
              ),
            ),
          ],
        ));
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
        padding: const EdgeInsets.all(1.0),
        child: SvgPicture.asset(
          Assets.appLogoRectangle,
        ),
      );
}
