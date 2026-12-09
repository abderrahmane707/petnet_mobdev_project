import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:petnet_mobdev_project/core/config/service_locator.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/auth/presentation/screens/splash_screen.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  GetIt.I.registerLazySingleton<ProfileRepository>(() => ProfileRepository());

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

      // Member B Cubits:
      BlocProvider<ProfileCubit>(create: (_) => ProfileCubit()),

      // BlocProvider<RequestsCubit>(create: (_) => RequestsCubit()),
      // BlocProvider<SettingsCubit>(create: (_) => SettingsCubit()),
    ];

    final app = MaterialApp(
      title: 'PetNet',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const SplashScreen(),
    );

    return MultiBlocProvider(providers: providers, child: app);
  }
}
