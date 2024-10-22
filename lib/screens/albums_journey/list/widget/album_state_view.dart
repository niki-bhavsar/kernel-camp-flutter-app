import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/albums_journey/list/album_bloc.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';
import '../bloc/album_state.dart';

class AlbumStateView extends StatelessWidget {
  final AlbumState state;

  const AlbumStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is AlbumLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is AlbumErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<AlbumBloc>().fetchAlbums();
        },
      );
    }

    return StateView(
        title: 'albumsJourney_albumsScreen_title'.tr(),
        message: 'albumsJourney_albumsScreen_noData'.tr(),
        action: 'action_try_again'.tr(),
        onAction: () {
          context.read<AlbumBloc>().fetchAlbums();
        });
  }
}
