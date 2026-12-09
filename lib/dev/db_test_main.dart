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
  runApp(const MaterialApp(home: DbTestScreen()));
}

class DbTestScreen extends StatefulWidget {
  const DbTestScreen({super.key});

  @override
  State<DbTestScreen> createState() => _DbTestScreenState();
}

class _DbTestScreenState extends State<DbTestScreen> {
  Future<Map<String, int>> _counts() async {
    final db = await DbHelper.instance.database;
    final result = <String, int>{};
    for (final table in DbHelper.tables) {
      result[table] = Sqflite.firstIntValue(
            await db.rawQuery('SELECT COUNT(*) FROM $table'),
          ) ??
          0;
    }
    return result;
  }

  Future<List<Map<String, Object?>>> _animals() async {
    final db = await DbHelper.instance.database;
    return db.query('animals', orderBy: 'created_at');
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Day 1 - database and widgets')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Tables', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          FutureBuilder<Map<String, int>>(
            future: _counts(),
            builder: (_, snapshot) {
              if (snapshot.hasError) return Text('Error: ${snapshot.error}');
              if (!snapshot.hasData) return const LinearProgressIndicator();
              return Column(
                children: [
                  for (final e in snapshot.data!.entries)
                    ListTile(
                      dense: true,
                      title: Text(e.key),
                      trailing: Text('${e.value}'),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          Text('Animals read back', style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          FutureBuilder<List<Map<String, Object?>>>(
            future: _animals(),
            builder: (_, snapshot) {
              if (!snapshot.hasData) return const SizedBox.shrink();
              return Column(
                children: [
                  for (final a in snapshot.data!)
                    ListTile(
                      dense: true,
                      title: Text('${a['name']} (${a['species']})'),
                      subtitle: Text('${a['breed']} - ${a['distance_km']} km'),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: () async {
              await DbHelper.instance.reset();
              setState(() {});
            },
            child: const Text('Reset database (delete and reseed)'),
          ),
          const SizedBox(height: 24),
          Text('Widgets', style: theme.textTheme.titleLarge),
          const SizedBox(height: 12),
          MyProgressButton(
            label: 'Progress button: success',
            onPressed: () async {
              await Future.delayed(const Duration(seconds: 1));
              return const ReturnResult.ok('Saved successfully');
            },
          ),
          const SizedBox(height: 10),
          MyProgressButton(
            label: 'Progress button: failure',
            kind: ButtonKind.secondary,
            onPressed: () async {
              await Future.delayed(const Duration(seconds: 1));
              return const ReturnResult.fail('Email already used');
            },
          ),
          const SizedBox(height: 10),
          MyProgressButton(
            label: 'Progress button: exception',
            kind: ButtonKind.destructive,
            onPressed: () async {
              await Future.delayed(const Duration(milliseconds: 500));
              throw Exception('boom');
            },
          ),
          const SizedBox(height: 10),
          MyProgressButton(
            label: 'Progress button: silent',
            silent: true,
            onPressed: () async {
              await Future.delayed(const Duration(seconds: 1));
              return const ReturnResult.ok('You will not see this');
            },
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () => MySnackBar.success(context, 'Green snackbar'),
                  child: const Text('Success'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton(
                  onPressed: () => MySnackBar.error(context, 'Red snackbar'),
                  child: const Text('Error'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton(
            onPressed: () => MyConfirmationDialog.show(
              context,
              dialogType: 'delete',
              title: 'Delete Felfel?',
              message: 'This cannot be undone.',
              confirmLabel: 'Delete',
              onConfirm: () async {
                await Future.delayed(const Duration(seconds: 1));
                return const ReturnResult.ok('Felfel deleted');
              },
            ),
            child: const Text('Confirmation dialog: delete'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => MyConfirmationDialog.show(
              context,
              title: 'Log out?',
              message: 'You will need to sign in again.',
              confirmLabel: 'Log out',
              onConfirm: () async {
                await Future.delayed(const Duration(milliseconds: 500));
                return const ReturnResult.fail('Could not log out');
              },
            ),
            child: const Text('Confirmation dialog: confirm (fails)'),
          ),
        ],
      ),
    );
  }
}