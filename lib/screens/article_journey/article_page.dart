import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/article.dart';
import 'package:kernel_camp/data/repository/article_repository.dart';
import 'package:kernel_camp/extension/buid_context_extension.dart';
import 'package:kernel_camp/screens/article_journey/article_cubit.dart';
import 'package:kernel_camp/screens/article_journey/state/article_state.dart';
import 'package:kernel_camp/screens/article_journey/widget/article_state_view.dart';
import 'package:kernel_camp/widget/scaffold_body.dart';

import 'add_article/add_article_page.dart';
import 'widget/article_card.dart';

class ArticlePage extends StatelessWidget {
  const ArticlePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ArticleCubit(
        articleRepository: GetIt.instance.get<ArticleRepository>(),
      )..fetchArticles(),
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
    return ScaffoldBody(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          title: Text('External Articles'),
          centerTitle: false,
          forceMaterialTransparency: true,
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            final result = await AddArticlePage.show(context);
            if (result != null && context.mounted) {
              context.showSnackBar("Article Added!");
              context.read<ArticleCubit>().fetchArticles();
            }
          },
          child: Icon(
            Icons.add,
            color: Theme.of(context).colorScheme.surface,
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: BlocBuilder<ArticleCubit, ArticleState>(
            builder: (context, state) {
              if (state is ArticleResultState && state.list.isNotEmpty) {
                final articles = state.list;
                final crossAxisCount = max((MediaQuery.of(context).size.width / 240).toInt(), 1);
                return AlignedGridView.count(
                  itemCount: articles.length,
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 16.0,
                  crossAxisSpacing: 16.0,
                  itemBuilder: (BuildContext context, int index) {
                    Article article = articles[index];
                    return ArticleCard(
                      article: article,
                      maxHeight: crossAxisCount == 1 ? 180 : 140,
                    );
                  },
                );
              } else {
                return ArticleStateView(state: state);
              }
            },
          ),
        ),
      ),
    );
  }

  int getCrossAxisCount(BuildContext context) {
    final deviceWidth = MediaQuery.of(context).size.width;
    if (deviceWidth < 600) return 1;
    return (deviceWidth / 300).toInt();
  }
}
