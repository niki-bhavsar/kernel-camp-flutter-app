import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:kernel_camp/data/entity/model/contact.dart';

class Analytics {
  final _firebaseAnalytics = FirebaseAnalytics.instance;

  static Analytics? _instance;

  Analytics._();

  static Analytics get instance => _instance ??= Analytics._();

  setUserProperty(Contact contact) async {
    await _firebaseAnalytics.setUserProperty(
      name: 'location',
      value: contact.officeLocation == '2' ? "Vadodara" : "Nashville",
    );
    await _firebaseAnalytics.setUserProperty(
      name: 'department',
      value: contact.department,
    );
    await _firebaseAnalytics.setUserProperty(
      name: 'designation',
      value: contact.userRole,
    );
  }
}
