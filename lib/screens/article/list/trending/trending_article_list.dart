import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/article.dart';
import 'package:kernel_camp/data/repository/article_repository.dart';
import 'package:kernel_camp/screens/home/widget/dashboard_subtitle.dart';

import '../../../home/bloc/home_event.dart';
import '../../../home/home_bloc.dart';
import '../article_cubit.dart';
import '../state/article_state.dart';
import '../widget/link_preview.dart';

class TrendingArticleList extends StatelessWidget {
  const TrendingArticleList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ArticleCubit(
        articleRepository: context.read<ArticleRepository>(),
      )..fetchTrending(),
      child: ArticlePageScaffold(),
    );
  }
}

class ArticlePageScaffold extends StatefulWidget {
  const ArticlePageScaffold({super.key});

  @override
  State<ArticlePageScaffold> createState() => _ArticlePageScaffoldState();
}

class _ArticlePageScaffoldState extends State<ArticlePageScaffold> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 264,
      child: BlocBuilder<ArticleCubit, ArticleState>(
        builder: (context, state) {
          if (state is ArticleResultState && state.list.isNotEmpty) {
            var articles = state.list;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DashboardSubtitle(
                  title: 'External Articles',
                  onViewAllClick: () async {
                    await context.navigateAndPush(AppRoute.articles);
                    if (context.mounted) {
                      context.read<HomeBloc>().add(HomeFetchDashboardDataEvent());
                    }
                  },
                ),
                Expanded(
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 4),
                    itemCount: articles.length,
                    itemBuilder: (context, index) {
                      Article article = articles[index];
                      return SizedBox(
                        width: 260,
                        height: 240,
                        child: LinkPreview(article: article),
                      );
                    },
                  ),
                ),
              ],
            );
          } else {
            return SizedBox();
          }
        },
      ),
    );
  }
}
