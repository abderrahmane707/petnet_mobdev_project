import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_repository.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/my_animals_repository.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:petnet_mobdev_project/features/saved/data/saved_repository.dart';

final GetIt getIt = GetIt.instance;

void setupLocator() {
  // Member A repositories:
  GetIt.I.registerLazySingleton<AnimalsRepository>(() => AnimalsRepository());
  GetIt.I.registerLazySingleton<SavedRepository>(() => SavedRepository());
  GetIt.I.registerLazySingleton<AuthRepository>(() => AuthRepository());
  // TODO: register MessagesRepository
  // GetIt.I.registerLazySingleton<MessagesRepository>(() => MessagesRepository());

  // Member B repositories:
  GetIt.I.registerLazySingleton<ProfileRepository>(() => ProfileRepository());
  GetIt.I.registerLazySingleton<MyAnimalsRepository>(() => MyAnimalsRepository());
  // TODO: register RequestsRepository
  // GetIt.I.registerLazySingleton<RequestsRepository>(() => RequestsRepository());
  // TODO: register SettingsRepository
  // GetIt.I.registerLazySingleton<SettingsRepository>(() => SettingsRepository());
}
