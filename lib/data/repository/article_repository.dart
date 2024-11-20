import 'package:kernel_camp/data/entity/model/article.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/service/article_services.dart';

abstract interface class ArticleRepository {
  Future<List<Article>> getAll();

  Future<List<Article>> getTrending();

  Future save(String link);

  Future update(Article article);
}

base class ArticleRepositoryImpl implements ArticleRepository {
  final ArticleServices articleServices;
  final SessionPref sessionPref;

  ArticleRepositoryImpl({
    required this.sessionPref,
    required this.articleServices,
  });

  @override
  Future<List<Article>> getAll() async {
    List<Article> articles = [];
    if (sessionPref.isManager()) {
      articles.addAll(await articleServices.getAllPendingReview());
    } else {
      articles.addAll(await articleServices.getMyPendingReview(sessionPref.getUserId()));
    }
    articles.addAll(await articleServices.getAllApproved());
    return articles;
  }

  @override
  Future save(String link) async {
    final approved = sessionPref.isManager();
    articleServices.save(link, sessionPref.getUserId(), sessionPref.getUserName(), approved);
  }

  @override
  Future<List<Article>> getTrending() {
    return articleServices.getTrending();
  }

  @override
  Future update(Article article) {
    return articleServices.update(article, sessionPref.getUserId(), sessionPref.getUserName());
  }
}
