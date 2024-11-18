import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:kernel_camp/data/entity/model/article.dart';
import 'package:kernel_camp/data/repository/article_repository.dart';

import 'state/article_state.dart';

class ArticleCubit extends Cubit<ArticleState> {
  final ArticleRepository articleRepository;

  ArticleCubit({
    required this.articleRepository,
  }) : super(ArticleState());

  fetchArticles() async {
    emit(ArticleLoadingState());
    final articles = await articleRepository.getAll();
    emit(ArticleResultState(list: articles));
  }

  fetchTrending() async {
    emit(ArticleLoadingState());
    final articles = await articleRepository.getTrending();
    emit(ArticleResultState(list: articles));
  }

  saveArticles(String link) async {
    emit(ArticleLoadingState());
    final articles = await articleRepository.save(link);
    emit(ArticleResultState(list: articles));
  }

  update(Article article) async {
    emit(ArticleLoadingState());
    await articleRepository.update(article);
    fetchArticles();
  }
}
