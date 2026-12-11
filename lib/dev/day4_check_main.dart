import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_cubit.dart';
import 'package:petnet_mobdev_project/features/requests/logic/requests_state.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_state.dart';



import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/database/db_helper.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/my_confirmation_dialog.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';
import 'package:sqflite/sqflite.dart';
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SettingsCubit()),
        BlocProvider(create: (_) => RequestsCubit()),
      ],
      child: const MaterialApp(home: Day4CheckScreen()),
    ),
  );
}

class Day4CheckScreen extends StatelessWidget {
  const Day4CheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = context.read<SettingsCubit>();
    final requests = context.read<RequestsCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('Day 4 - settings and requests')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          BlocBuilder<SettingsCubit, SettingsState>(
            builder: (_, s) => Text(
              'language: ${s.language}   push: ${s.push}   previews: ${s.previews}   has_plus: ${s.hasPlus}',
            ),
          ),
          const SizedBox(height: 12),
          MyProgressButton(
            label: 'Language: fr',
            onPressed: () => settings.setLanguage('fr'),
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Language: ar',
            onPressed: () => settings.setLanguage('ar'),
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Language: xx (must fail)',
            kind: ButtonKind.destructive,
            onPressed: () => settings.setLanguage('xx'),
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Toggle push',
            kind: ButtonKind.secondary,
            onPressed: () => settings.setPush(!settings.state.push),
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Toggle has_plus',
            kind: ButtonKind.secondary,
            onPressed: () => settings.setHasPlus(!settings.state.hasPlus),
          ),
          const Divider(height: 32),
          BlocBuilder<RequestsCubit, RequestsState>(
            builder: (_, s) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('received (pending): ${s.received.length}'),
                for (final r in s.received)
                  Text('  ${r.id} ${r.requesterName} for ${r.animalName} [${r.status}]'),
                const SizedBox(height: 8),
                Text('sent: ${s.sent.length}'),
                for (final r in s.sent)
                  Text('  ${r.id} ${r.animalName} to ${r.requesterName} [${r.status}]'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          MyProgressButton(
            label: 'Accept first received',
            onPressed: () async {
              final list = requests.state.received;
              return requests.answer(list.first.id, 'accepted');
            },
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Decline first received',
            kind: ButtonKind.secondary,
            onPressed: () async {
              final list = requests.state.received;
              return requests.answer(list.first.id, 'declined');
            },
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Add sent request (Mina, Foster)',
            onPressed: () => requests.addSent(
              animalId: 'mina',
              animalName: 'Mina',
              shelterName: 'Refuge El Rifq',
              type: 'Foster',
              message: 'Test message',
            ),
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Add sent request with a bad type (must fail)',
            kind: ButtonKind.destructive,
            onPressed: () => requests.addSent(
              animalId: 'mina',
              animalName: 'Mina',
              shelterName: 'Refuge El Rifq',
              type: 'Buy',
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton(
            onPressed: () async {
              await DbHelper.instance.reset();
              await settings.load();
              await requests.load();
            },
            child: const Text('Reset database'),
          ),
        ],
      ),
    );
  }
}