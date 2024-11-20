import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:kernel_camp/data/entity/model/notification.dart';

import 'base_service.dart';

class NotificationServices extends BaseService {
  final FirebaseFirestore _fireStore = FirebaseFirestore.instance;

  Future<List<Notification>> getNotifications(String userId) async {
    final querySnapshot = await _fireStore
        .collection('notifications')
        .where('user_id', isEqualTo: userId)
        .orderBy("created_at", descending: true)
        .get();

    return List<Notification>.from(
      querySnapshot.docs.map((doc) => Notification.fromJson(doc.data())),
    );
  }

  Future deleteUserNotifications(String userId) async {
    final querySnapshot =
        await _fireStore.collection('notifications').where('user_id', isEqualTo: userId).get();

    for (QueryDocumentSnapshot doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
  }
}
