import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/features/animals/data/animals_repository.dart';
import 'package:petnet_mobdev_project/features/auth/data/auth_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/conversations_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/notifications_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_repository.dart';
import 'package:petnet_mobdev_project/features/organizations/data/directory_repository.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/my_animals_repository.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:petnet_mobdev_project/features/saved/data/saved_repository.dart';
import 'package:petnet_mobdev_project/features/requests/data/repositories/requests_repository.dart';
import 'package:petnet_mobdev_project/features/settings/data/repositories/settings_repository.dart';

final GetIt getIt = GetIt.instance;

void setupLocator() {
  // Member A repositories:
  GetIt.I.registerLazySingleton<AnimalsRepository>(() => AnimalsRepository());
  GetIt.I.registerLazySingleton<SavedRepository>(() => SavedRepository());
  GetIt.I.registerLazySingleton<AuthRepository>(() => AuthRepository());
  GetIt.I.registerLazySingleton<MessagesRepository>(() => MessagesRepository());
  GetIt.I.registerLazySingleton<ConversationsRepository>(
    () => ConversationsRepository(),
  );
  GetIt.I.registerLazySingleton<DirectoryRepository>(
    () => DirectoryRepository(),
  );

  // Member B repositories:
  GetIt.I.registerLazySingleton<ProfileRepository>(() => ProfileRepository());
  GetIt.I.registerLazySingleton<MyAnimalsRepository>(() => MyAnimalsRepository());
  GetIt.I.registerLazySingleton<RequestsRepository>(() => RequestsRepository());
  GetIt.I.registerLazySingleton<SettingsRepository>(() => SettingsRepository());
  GetIt.I.registerLazySingleton<NotificationsRepository>(() => NotificationsRepository());
}