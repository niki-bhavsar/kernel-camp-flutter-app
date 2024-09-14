import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import '../preference/session_pref.dart';
import 'base_service.dart';


class NotificationServices extends BaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  Future<QuerySnapshot> getNotifications() async {
    try {
      final sessionPref = GetIt.instance.get<SessionPref>();
      String userId = sessionPref.getUserId();
      QuerySnapshot querySnapshot = await _firestore
          .collection('notifications')
          .where('user_id', isEqualTo: userId)
          .get();

    return querySnapshot;

    } catch (e) {
      rethrow;
    }
  }

  Future<bool> deleteUserNotifications() async {
    try {
      // Get all documents in the user_notifications sub-collection
      final sessionPref = GetIt.instance.get<SessionPref>();
      String userId = sessionPref.getUserId();

      QuerySnapshot querySnapshot = await _firestore
          .collection('notifications').where('user_id', isEqualTo: userId)
          .get();

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        await doc.reference.delete();
      }
      return true;
    } catch (e) {
      return false;
    }
  }
}
