import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/services/notification_service.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/features/messages/data/notifications_repository.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/notifications_state.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_cubit.dart';
import 'package:petnet_mobdev_project/features/settings/logic/settings_state.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';

/// Stand-alone FCM check (does not start the real app):
///   flutter run -t lib/dev/fcm_check_main.dart
/// It shows the permission, the token, the push setting, and the rows of the
/// notifications table, so you can test FCM and the database separately.
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => SettingsCubit()),
        BlocProvider(create: (_) => NotificationsCubit()),
      ],
      child: const MaterialApp(home: FcmCheckScreen()),
    ),
  );

  NotificationService.instance.init();
}

class FcmCheckScreen extends StatefulWidget {
  const FcmCheckScreen({super.key});

  @override
  State<FcmCheckScreen> createState() => _FcmCheckScreenState();
}

class _FcmCheckScreenState extends State<FcmCheckScreen> {
  late Future<String> _info = _loadInfo();

  Future<String> _loadInfo() async {
    // init() runs in parallel in main(); give it a moment, then read.
    await Future<void>.delayed(const Duration(seconds: 2));
    final messaging = FirebaseMessaging.instance;
    final settings = await messaging.getNotificationSettings();
    final token = await messaging.getToken();
    return 'permission: ${settings.authorizationStatus.name}\n'
        'topic: ${NotificationService.topic}\n'
        'token:\n$token';
  }

  Future<ReturnResult> _fakeNotification() async {
    final result = await NotificationsRepository().saveIncoming(
      id: 'fcm_test_${DateTime.now().microsecondsSinceEpoch}',
      kind: 'listing',
      title: 'Test notification',
      subtitle: 'Saved directly in the database (no Firebase).',
    );
    if (mounted) context.read<NotificationsCubit>().load();
    return result.state ? const ReturnResult.ok('Row saved') : result;
  }

  Future<ReturnResult> _topic(bool on) async {
    await NotificationService.instance.setTopicSubscribed(on);
    return ReturnResult.ok(on ? 'Subscribed' : 'Unsubscribed');
  }

  @override
  Widget build(BuildContext context) {
    final settings = context.read<SettingsCubit>();

    return Scaffold(
      appBar: AppBar(title: const Text('FCM check')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          FutureBuilder<String>(
            future: _info,
            builder: (_, snap) {
              if (!snap.hasData) {
                return const Text('Starting FCM...');
              }
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SelectableText(snap.data!),
                  const SizedBox(height: 8),
                  MyProgressButton(
                    label: 'Copy token',
                    onPressed: () async {
                      final token = await FirebaseMessaging.instance.getToken();
                      await Clipboard.setData(ClipboardData(text: token ?? ''));
                      return const ReturnResult.ok('Token copied');
                    },
                  ),
                ],
              );
            },
          ),
          const Divider(height: 32),
          BlocBuilder<SettingsCubit, SettingsState>(
            builder: (_, s) => SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('Push notifications (settings)'),
              subtitle: const Text('On = subscribed to the topic'),
              value: s.push,
              onChanged: (v) => settings.setPush(v),
            ),
          ),
          MyProgressButton(
            label: 'Subscribe topic',
            onPressed: () => _topic(true),
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Unsubscribe topic',
            onPressed: () => _topic(false),
          ),
          const SizedBox(height: 8),
          MyProgressButton(
            label: 'Save a fake notification',
            onPressed: _fakeNotification,
          ),
          const Divider(height: 32),
          BlocBuilder<NotificationsCubit, NotificationsState>(
            builder: (_, s) => Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Table notifications: ${s.items.length} rows, '
                  '${s.unreadCount} unread',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                for (final n in s.items)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    leading: Icon(
                      n.unread ? Icons.circle : Icons.circle_outlined,
                      size: 12,
                    ),
                    title: Text(n.title),
                    subtitle: Text('${n.subtitle}\n${n.id} · ${n.time}'),
                    isThreeLine: true,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}