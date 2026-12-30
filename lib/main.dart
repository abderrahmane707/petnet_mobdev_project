
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/services/sync/subscription_sync.dart';
import 'package:petnet_mobdev_project/core/services/sync/sync_controller.dart';
import 'package:petnet_mobdev_project/core/widgets/offline_banner.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_state.dart';
import 'package:get_it/get_it.dart';

import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/core/config/service_locator.dart';
import 'package:petnet_mobdev_project/core/services/notification_service.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/splash_screen.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_cubit.dart';
import 'package:petnet_mobdev_project/features/organizations/logic/directory_cubit.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';
import 'package:petnet_mobdev_project/features/profile/data/models/user_model.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_state.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_cubit.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  // FCM: the background handler must be registered before runApp.
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  // All repositories are registered here (ProfileRepository was registered
  // twice before: in main and in setupLocator, which makes GetIt throw).
  setupLocator();

  // TEMP (delete when A's sign up/sign in call ProfileRepository.create /
  // setCurrent): makes sure a current user exists so Profile and
  // "My animals" work before real sign in is wired.
  final profileRepo = GetIt.I<ProfileRepository>();
  await profileRepo.create(
    const UserModel(
      id: 'demo_shelter',
      name: 'Refuge El Rifq',
      email: 'shelter@petnet.dz',
      phone: '0550000000',
      wilaya: 'Alger',
      role: 'shelter',
      orgName: 'Refuge El Rifq',
    ),
  );
  runApp(const PetNetApp());

  // Permission, token, handlers and topic. Not awaited: never delays startup.
  NotificationService.instance.init();
}

class PetNetApp extends StatelessWidget {
  const PetNetApp({super.key});

  @override
  Widget build(BuildContext context) {
    final providers = <BlocProvider>[
      // Member A Cubits:
      BlocProvider<AnimalsCubit>(create: (_) => AnimalsCubit()..load()),
      BlocProvider<SavedCubit>(create: (_) => SavedCubit()..load()),
      BlocProvider<AuthCubit>(create: (_) => AuthCubit()..restoreSession()),
      BlocProvider<MessagesCubit>(create: (_) => MessagesCubit()..loadThreads()),
      BlocProvider<DirectoryCubit>(create: (_) => DirectoryCubit()..load()),

      // Member B Cubits:
      BlocProvider<ProfileCubit>(create: (_) => ProfileCubit()),
      BlocProvider<MyAnimalsCubit>(create: (_) => MyAnimalsCubit()),
      BlocProvider<RequestsCubit>(create: (_) => RequestsCubit()),
      BlocProvider<SettingsCubit>(create: (_) => SettingsCubit()),
      BlocProvider<NotificationsCubit>(create: (_) => NotificationsCubit()),
    ];

    return MultiBlocProvider(
      providers: providers,
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settings) {
          return MaterialApp(
            title: 'PetNet',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            locale: Locale(settings.language),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) => BlocListener<ProfileCubit, ProfileState>(
              listenWhen: (previous, current) =>
                  previous.user.wilaya.trim() != current.user.wilaya.trim(),
              listener: (context, _) {
                context.read<AnimalsCubit>().reloadQuietly();
              },
              child: OfflineBannerHost(
                child: _SessionReloader(
                  child: child ?? const SizedBox.shrink(),
                ),
              ),
            ),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}

class _SessionReloader extends StatefulWidget {
  final Widget child;

  const _SessionReloader({required this.child});

  @override
  State<_SessionReloader> createState() => _SessionReloaderState();
}

class _SessionReloaderState extends State<_SessionReloader> {
  StreamSubscription<void>? _sub;
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(
      onResume: SubscriptionSync.instance.recheck,
    );
    _sub = SyncController.instance.sessionReset.listen((_) {
      if (!mounted) return;
      context.read<SavedCubit>().load();
      context.read<RequestsCubit>().load();
      context.read<MessagesCubit>().loadThreads();
      context.read<NotificationsCubit>().load();
      context.read<MyAnimalsCubit>().load();
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
