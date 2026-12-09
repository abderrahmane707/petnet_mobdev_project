import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_cubit.dart';
import 'package:petnet_mobdev_project/features/profile/logic/profile_state.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  GetIt.I.registerLazySingleton<ProfileRepository>(() => ProfileRepository());
  runApp(
    BlocProvider(
      create: (_) => ProfileCubit(),
      child: const MaterialApp(home: ProfileTestScreen()),
    ),
  );
}

class ProfileTestScreen extends StatelessWidget {
  const ProfileTestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Day 2 - ProfileCubit')),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          final user = state.user;
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Text('status: ${state.status.name}'),
              if (state.message.isNotEmpty) Text('message: ${state.message}'),
              const SizedBox(height: 8),
              Text('id: ${user.id}'),
              Text('name: ${user.name}'),
              Text('email: ${user.email}'),
              Text('phone: ${user.phone}'),
              Text('wilaya: ${user.wilaya}'),
              Text('role: ${user.role}'),
              const SizedBox(height: 20),
              MyProgressButton(
                label: 'Save name: Sara Benali',
                onPressed: () => cubit.save(user.copyWith(name: 'Sara Benali')),
              ),
              const SizedBox(height: 10),
              MyProgressButton(
                label: 'Save wilaya: Oran',
                onPressed: () => cubit.save(user.copyWith(wilaya: 'Oran')),
              ),
              const SizedBox(height: 10),
              MyProgressButton(
                label: 'Save role: owner',
                onPressed: () => cubit.save(user.copyWith(role: 'owner')),
              ),
              const SizedBox(height: 10),
              MyProgressButton(
                label: 'Save invalid email (must fail)',
                kind: ButtonKind.destructive,
                onPressed: () => cubit.save(user.copyWith(email: 'abc')),
              ),
              const SizedBox(height: 10),
              MyProgressButton(
                label: 'Save short name (must fail)',
                kind: ButtonKind.secondary,
                onPressed: () => cubit.save(user.copyWith(name: 'Al')),
              ),
              const SizedBox(height: 10),
              OutlinedButton(
                onPressed: () async {
                  await DbHelper.instance.reset();
                  await cubit.load();
                },
                child: const Text('Reset database'),
              ),
            ],
          );
        },
      ),
    );
  }
}
