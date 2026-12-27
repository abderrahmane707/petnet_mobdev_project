import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/config/service_locator.dart';
import 'package:petnet_mobdev_project/features/messages/data/conversations_repository.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  setupLocator();
  runApp(
    const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ConversationsCheckScreen(),
    ),
  );
}

class ConversationsCheckScreen extends StatefulWidget {
  const ConversationsCheckScreen({super.key});

  @override
  State<ConversationsCheckScreen> createState() =>
      _ConversationsCheckScreenState();
}

class _ConversationsCheckScreenState extends State<ConversationsCheckScreen> {
  final _peerUidCtrl = TextEditingController();
  final _peerNameCtrl = TextEditingController();
  final _repo = GetIt.I<ConversationsRepository>();
  final _profileRepo = GetIt.I<ProfileRepository>();

  String _myName = '';
  String? _firstId;
  String? _lastId;
  String _log = '';
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _loadCurrentName();
  }

  Future<void> _loadCurrentName() async {
    final user = FirebaseAuth.instance.currentUser;
    String name = '';
    try {
      final profile = await _profileRepo.current();
      name = profile?.name.trim() ?? '';
    } catch (_) {}
    if (name.isEmpty) {
      name = user?.displayName?.trim() ?? '';
    }
    if (mounted) {
      setState(() => _myName = name);
    }
  }

  @override
  void dispose() {
    _peerUidCtrl.dispose();
    _peerNameCtrl.dispose();
    super.dispose();
  }

  void _record(String line) {
    debugPrint('[conversations_check] $line');
    if (!mounted) return;
    setState(() => _log = '$line\n$_log');
  }

  Future<void> _open({required bool isSecond}) async {
    final peerUid = _peerUidCtrl.text.trim();
    final peerName = _peerNameCtrl.text.trim();
    setState(() => _busy = true);
    try {
      final id = await _repo.openWith(peerUid, peerName);
      if (!isSecond) {
        _firstId = id;
        _lastId = id;
        _record('Open -> id=$id');
      } else {
        _lastId = id;
        final same = id != null && id == _firstId;
        _record('Open again -> id=$id (same as first: $same)');
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _sendTest() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _record('Send -> no signed-in user.');
      return;
    }
    final peerUid = _peerUidCtrl.text.trim();
    final id = _lastId ??
        (peerUid.isNotEmpty
            ? ConversationsRepository.conversationId(user.uid, peerUid)
            : '');
    if (id.isEmpty) {
      _record('Send -> enter a peer uid or tap Open first.');
      return;
    }

    final text = 'Test message at ${DateTime.now().toIso8601String()}';
    setState(() => _busy = true);
    try {
      final result = await _repo.send(id, text);
      _record(
        'Send($id) -> state=${result.state}, message="${result.message}"',
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Day 3 - Conversations Check')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          if (user == null)
            const Card(
              color: Color(0xFFFFF3E0),
              child: Padding(
                padding: EdgeInsets.all(14),
                child: Text(
                  'Nobody is signed in. Sign in using the main app first, '
                  'then run this check screen again.',
                ),
              ),
            )
          else
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Signed-in user', style: theme.textTheme.titleMedium),
                    const SizedBox(height: 6),
                    SelectableText('uid: ${user.uid}'),
                    SelectableText(
                      'name: ${_myName.isEmpty ? '(empty)' : _myName}',
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 16),
          TextField(
            controller: _peerUidCtrl,
            decoration: const InputDecoration(
              labelText: 'Peer uid',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _peerNameCtrl,
            decoration: const InputDecoration(
              labelText: 'Peer name',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: _busy ? null : () => _open(isSecond: false),
            child: const Text('Open'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _busy ? null : () => _open(isSecond: true),
            child: const Text('Open again'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _busy ? null : _sendTest,
            child: const Text('Send test message'),
          ),
          const SizedBox(height: 20),
          Text('Results', style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          SelectableText(_log.isEmpty ? '(none yet)' : _log),
        ],
      ),
    );
  }
}
