import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/screens/article_journey/article_cubit.dart';
import 'package:kernel_camp/screens/article_journey/state/article_state.dart';
import 'package:kernel_camp/widget/progress.dart';
import 'package:kernel_camp/widget/state_view.dart';

class ArticleStateView extends StatelessWidget {
  final ArticleState state;

  const ArticleStateView({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    var st = state;
    if (st is ArticleLoadingState) {
      return const ProgressView(
        isLoading: true,
        child: SizedBox(),
      );
    } else if (st is ArticleErrorState) {
      return StateView(
        title: 'stateView_message'.tr(),
        message: st.error,
        action: 'tryAgain_button_title'.tr(),
        onAction: () {
          context.read<ArticleCubit>().fetchArticles();
        },
      );
    }

    return StateView(
      title: 'notificationJourney_notification_title'.tr(),
      message: 'notificationJourney_notification_nofound'.tr(),
      action: 'action_try_again'.tr(),
      onAction: () {
        context.read<ArticleCubit>().fetchArticles();
      },
    );
  }
}
