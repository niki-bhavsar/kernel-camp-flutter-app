import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kernel_camp/data/entity/model/article.dart';

import 'base_service.dart';

class ArticleServices extends BaseService {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  Future<List<Article>> getAllApproved() async {
    final querySnapshot = await _fireStore
        .collection('articles')
        .where("is_approved", isEqualTo: true)
        .orderBy("created_at", descending: true)
        .limit(50)
        .get();

    return toArticle(querySnapshot);
  }

  Future<List<Article>> getAllPendingReview() async {
    final querySnapshot = await _fireStore
        .collection('articles')
        .where("is_approved", isEqualTo: false)
        .orderBy("created_at", descending: true)
        .limit(25)
        .get();

    return toArticle(querySnapshot);
  }

  Future<List<Article>> getMyPendingReview(String userId) async {
    final querySnapshot = await _fireStore
        .collection('articles')
        .where("created_by", isEqualTo: userId)
        .where("is_approved", isEqualTo: false)
        .orderBy("created_at", descending: true)
        .limit(25)
        .get();

    return toArticle(querySnapshot);
  }

  Future<List<Article>> getTrending() async {
    final querySnapshot = await _fireStore
        .collection('articles')
        .where("is_approved", isEqualTo: true)
        .orderBy("created_at", descending: true)
        .limit(3)
        .get();

    return toArticle(querySnapshot);
  }

  List<Article> toArticle(QuerySnapshot<Map<String, dynamic>> querySnapshot) {
    return List<Article>.from(
      querySnapshot.docs.map((doc) {
        return Article.fromJson(doc.id, doc.data());
      }),
    );
  }

  Future save(
    String link,
    String userId,
    String name,
    bool approved,
  ) async {
    final params = {
      "link": link,
      "created_by": userId,
      "creator": name,
      "created_at": Timestamp.now(),
      "is_approved": approved,
    };
    await _fireStore.collection('articles').add(params);
  }

  Future update(Article article, String userId, String name) async {
    if (article.isApproved) {
      final params = {
        "is_approved": true,
        "approved_by": userId,
        "approver": name,
        "updated_at": Timestamp.now(),
      };
      await _fireStore.collection('articles').doc(article.id).update(params);
    } else {
      await _fireStore.collection('articles').doc(article.id).delete();
    }
  }
}
