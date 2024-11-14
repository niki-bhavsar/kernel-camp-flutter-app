import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/repository/article_repository.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/dashboard_repository.dart';
import 'package:kernel_camp/data/repository/notification_repository.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/data/repository/timecard_repository.dart';
import 'package:kernel_camp/data/repository/timeoff_repository.dart';
import 'package:kernel_camp/data/service/album_service.dart';
import 'package:kernel_camp/data/service/article_services.dart';
import 'package:kernel_camp/data/service/auth_service.dart';
import 'package:kernel_camp/data/service/contact_service.dart';
import 'package:kernel_camp/data/service/dashboard_service.dart';
import 'package:kernel_camp/data/service/notification_services.dart';
import 'package:kernel_camp/data/service/settings_service.dart';
import 'package:kernel_camp/data/service/timecard_service.dart';
import 'package:kernel_camp/data/service/timeoff_service.dart';

import 'album_repository.dart';
import 'auth_repository.dart';

registerDataModules(GetIt getIt) {
  _registerServiceModules(getIt);
  _registerRepositoryModules(getIt);
}

_registerServiceModules(GetIt getIt) {
  getIt.registerLazySingleton<AuthService>(
    () => AuthService(),
  );
  getIt.registerLazySingleton<ContactService>(
    () => ContactService(),
  );
  getIt.registerLazySingleton<SettingsService>(
    () => SettingsService(),
  );
  getIt.registerLazySingleton<DashboardService>(
    () => DashboardService(),
  );
  getIt.registerLazySingleton<TimeCardService>(
    () => TimeCardService(),
  );
  getIt.registerLazySingleton<TimeOffService>(
    () => TimeOffService(),
  );
  getIt.registerLazySingleton<NotificationServices>(
    () => NotificationServices(),
  );
  getIt.registerLazySingleton<AlbumServices>(
    () => AlbumServices(),
  );
}

_registerRepositoryModules(GetIt getIt) {
  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(getIt.get(), getIt.get()),
  );

  getIt.registerLazySingleton<SettingRepository>(
    () => SettingRepositoryImpl(getIt.get(), getIt.get()),
  );

  getIt.registerLazySingleton<ContactRepository>(
    () => ContactRepositoryImpl(getIt.get(), getIt.get()),
  );

  getIt.registerLazySingleton<DashboardRepository>(
    () => DashboardRepositoryImpl(getIt.get(), getIt.get()),
  );

  getIt.registerLazySingleton<TimeCardRepository>(
    () => TimeCardRepositoryImpl(getIt.get(), getIt.get()),
  );

  getIt.registerLazySingleton<TimeOffRepository>(
    () => TimeOffRepositoryImpl(getIt.get(), getIt.get()),
  );

  getIt.registerLazySingleton<NotificationRepository>(
    () => NotificationRepositoryImpl(getIt.get(), getIt.get()),
  );

  getIt.registerLazySingleton<AlbumRepository>(
    () => AlbumRepositoryImpl(getIt.get()),
  );

  getIt.registerLazySingleton<ArticleRepository>(
    () => ArticleRepositoryImpl(ArticleServices(), getIt.get()),
  );
}
