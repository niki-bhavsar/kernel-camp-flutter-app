import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../widget/progress.dart';
import '../../../../widget/state_view.dart';
import '../albums_bloc.dart';
import '../bloc/albums_event.dart';
import '../bloc/albums_state.dart';

class AlbumsStateView extends StatelessWidget {
  final AlbumsState state;


  const AlbumsStateView(
      {super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
      if (st is AlbumsLoadingState) {
        return const ProgressView(
          isLoading: true,
          child:  SizedBox(),
        );
      } else if (st is AlbumsErrorState) {
        return StateView(
          title: 'stateView_message'.tr(),
          message: st.error,
          action: 'tryAgain_button_title'.tr(),
          onAction: () {
            context.read<AlbumsBloc>().add(AlbumsFetchEvent());
          },
        );
      }

      return StateView(
          title: 'albumsJourney_albumsScreen_title'.tr(),
          message: 'albumsJourney_albumsScreen_noData'.tr(),
          action: 'action_try_again'.tr(),
          onAction: () {
            context.read<AlbumsBloc>().add(AlbumsFetchEvent());
          });
  }
}
