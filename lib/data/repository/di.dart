import 'package:get_it/get_it.dart';
import 'package:kernel_camp/data/repository/contact_repository.dart';
import 'package:kernel_camp/data/repository/setting_repository.dart';
import 'package:kernel_camp/data/service/auth_service.dart';
import 'package:kernel_camp/data/service/contact_service.dart';
import 'package:kernel_camp/data/service/settings_service.dart';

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
}


