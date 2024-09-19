import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/entity/model/notification.dart';

import '../preference/session_pref.dart';
import 'base_service.dart';

class NotificationServices extends BaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<List<Notification>> getNotifications() async {
    final sessionPref = GetIt.instance.get<SessionPref>();
    String userId = sessionPref.getUserId();
    final querySnapshot = await _firestore
        .collection('notifications')
        .where('user_id', isEqualTo: userId)
        .orderBy("created_at", descending: true)
        .get();

    return List<Notification>.from(
      querySnapshot.docs.map((doc) => Notification.fromJson(doc.data())),
    );
  }

  Future deleteUserNotifications() async {
    // Get all documents in the user_notifications sub-collection
    final sessionPref = GetIt.instance.get<SessionPref>();
    String userId = sessionPref.getUserId();

    QuerySnapshot querySnapshot =
        await _firestore.collection('notifications').where('user_id', isEqualTo: userId).get();

    for (QueryDocumentSnapshot doc in querySnapshot.docs) {
      await doc.reference.delete();
    }
  }
}
