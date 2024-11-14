import 'package:kernel_camp/data/entity/model/article.dart';

class ArticleState {}

class ArticleInitialState extends ArticleState {}

class ArticleLoadingState extends ArticleState {}

class ArticleResultState extends ArticleState {
  final List<Article> list;

  ArticleResultState({
    required this.list,
  });
}

class ArticleErrorState extends ArticleState {
  final String error;
  final bool isAuthError;

  ArticleErrorState({
    required this.error,
    required this.isAuthError,
  });
}
