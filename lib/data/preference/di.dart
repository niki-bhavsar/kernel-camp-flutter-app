import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:shared_preferences/shared_preferences.dart';

registerSharedPrefModules(GetIt getIt) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.reload();
  getIt.registerLazySingleton<SessionPref>(
    () => SessionPrefImpl(prefs),
  );
}
