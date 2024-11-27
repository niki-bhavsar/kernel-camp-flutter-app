import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/preference/session_pref.dart';
import 'package:kernel_camp/data/preference/session_pref_impl.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/data/repository/profile_repository.dart';
import 'package:kernel_camp/data/repository/report_repository.dart';
import 'package:kernel_camp/data/service/contact_service.dart';
import 'package:kernel_camp/data/service/dashboard_service.dart';
import 'package:kernel_camp/data/service/profile_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/service/report_service.dart';

Future registerGetItModules() async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  prefs.reload();

  var getIt = GetIt.instance;
  getIt.registerLazySingleton<SessionPref>(
    () => SessionPrefImpl(prefs),
  );

  getIt.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(
      sessionPref: getIt.get(),
      profileService: ProfileService(),
      contactRepository: getIt.get(),
    ),
  );

  getIt.registerLazySingleton<ContactRepository>(
    () => ContactRepositoryImpl(
      sessionPref: getIt.get(),
      contactService: ContactService(),
    ),
  );

  getIt.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(
      dashboardService: DashboardService(),
    ),
  );
  getIt.registerLazySingleton<ReportRepository>(
    () => ReportRepositoryImpl(
      reportService: ReportService(),
      sessionPref: getIt.get(),
    ),
  );
}
