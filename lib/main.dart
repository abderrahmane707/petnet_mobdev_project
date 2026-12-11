
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/config/service_locator.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/logic/auth_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/splash_screen.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';
import 'package:petnet_mobdev_project/features/profile/logic/my_animals_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/saved/logic/saved_cubit.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_state.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  setupLocator();

  runApp(const PetNetApp());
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

      // Member B Cubits:
      BlocProvider<ProfileCubit>(create: (_) => ProfileCubit()),
      BlocProvider<MyAnimalsCubit>(create: (_) => MyAnimalsCubit()),
      BlocProvider<RequestsCubit>(create: (_) => RequestsCubit()),
      BlocProvider<SettingsCubit>(create: (_) => SettingsCubit()),
    ];

    return MultiBlocProvider(
      providers: providers,
      child: BlocBuilder<SettingsCubit, SettingsState>(
        builder: (context, settings) {
          final code = settings.status == SettingsStatus.loading
              ? 'en'
              : (const ['en', 'fr', 'ar'].contains(settings.language)
                  ? settings.language
                  : 'en');

          return MaterialApp(
            title: 'PetNet',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale(code),
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}
