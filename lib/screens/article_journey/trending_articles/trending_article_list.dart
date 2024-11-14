import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/app/routes.dart';
import 'package:kernel_camp/data/entity/model/article.dart';
import 'package:kernel_camp/data/repository/article_repository.dart';
import 'package:kernel_camp/screens/article_journey/article_cubit.dart';
import 'package:kernel_camp/screens/article_journey/state/article_state.dart';
import 'package:kernel_camp/screens/article_journey/widget/link_preview.dart';

class TrendingArticleList extends StatelessWidget {
  const TrendingArticleList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ArticleCubit(
        articleRepository: GetIt.instance.get<ArticleRepository>(),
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Text(
                        'External Articles',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: Theme.of(context).colorScheme.shadow //appCustomBlackColor,
                            ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: TextButton(
                        onPressed: () {
                          context.navigateAndPush(AppRoute.articles);
                        },
                        child: Text(
                          "View All",
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: Theme.of(context).colorScheme.primary,
                              ),
                        ),
                      ),
                    ),
                  ],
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
