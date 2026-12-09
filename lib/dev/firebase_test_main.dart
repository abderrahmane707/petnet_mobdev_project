import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/core/widgets/my_progress_button.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';
import 'package:petnet_mobdev_project/core/widgets/custom_button.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? initError;
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e) {
    initError = e.toString();
  }
  runApp(MaterialApp(home: FirebaseTestScreen(initError: initError)));
}

class FirebaseTestScreen extends StatefulWidget {
  final String? initError;

  const FirebaseTestScreen({super.key, this.initError});

  @override
  State<FirebaseTestScreen> createState() => _FirebaseTestScreenState();
}

class _FirebaseTestScreenState extends State<FirebaseTestScreen> {
  static const _password = 'petnet2026';

  String _email = '';
  String _log = '';

  void _add(String line) {
    if (!mounted) return;
    setState(() => _log = '$line\n$_log');
  }

  Future<ReturnResult> _createAccount() async {
    final email = 'test_${DateTime.now().millisecondsSinceEpoch}@petnet.dz';
    try {
      final credential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: _password);
      _email = email;
      _add('Created $email (uid ${credential.user?.uid})');
      return const ReturnResult.ok('Account created');
    } on FirebaseAuthException catch (e) {
      _add('Auth error: ${e.code}');
      return ReturnResult.fail('Auth error: ${e.code}');
    }
  }

  Future<ReturnResult> _writeDocument() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const ReturnResult.fail('Create an account first');
    try {
      await FirebaseFirestore.instance.collection('users').doc(user.uid).set({
        'name': 'Test User',
        'role': 'owner',
        'email': user.email,
        'created_at': FieldValue.serverTimestamp(),
      });
      _add('Wrote users/${user.uid}');
      return const ReturnResult.ok('Document written');
    } on FirebaseException catch (e) {
      _add('Firestore error: ${e.code}');
      return ReturnResult.fail('Firestore error: ${e.code}');
    }
  }

  Future<ReturnResult> _readDocument() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return const ReturnResult.fail('Create an account first');
    try {
      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();
      if (!snapshot.exists) return const ReturnResult.fail('No document yet');
      _add('Read: ${snapshot.data()}');
      return const ReturnResult.ok('Document read');
    } on FirebaseException catch (e) {
      _add('Firestore error: ${e.code}');
      return ReturnResult.fail('Firestore error: ${e.code}');
    }
  }

  Future<ReturnResult> _signOut() async {
    await FirebaseAuth.instance.signOut();
    _add('Signed out');
    return const ReturnResult.ok('Signed out');
  }

  Future<ReturnResult> _signIn() async {
    if (_email.isEmpty)
      return const ReturnResult.fail('Create an account first');
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _email,
        password: _password,
      );
      _add('Signed in as $_email');
      return const ReturnResult.ok('Signed in');
    } on FirebaseAuthException catch (e) {
      _add('Auth error: ${e.code}');
      return ReturnResult.fail('Auth error: ${e.code}');
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final initError = widget.initError;

    if (initError != null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Day 2 - Firebase')),
        body: Padding(
          padding: const EdgeInsets.all(24),
          child: Text('Firebase init error:\n$initError'),
        ),
      );
    }

    final app = Firebase.app();
    final current = FirebaseAuth.instance.currentUser;

    return Scaffold(
      appBar: AppBar(title: const Text('Day 2 - Firebase')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Firebase OK', style: theme.textTheme.titleLarge),
          Text('app: ${app.name}'),
          Text('project: ${app.options.projectId}'),
          Text('signed in: ${current?.email ?? 'no'}'),
          const SizedBox(height: 16),
          MyProgressButton(
            label: '1. Create test account (Auth)',
            onPressed: () async {
              final result = await _createAccount();
              if (mounted) setState(() {});
              return result;
            },
          ),
          const SizedBox(height: 10),
          MyProgressButton(
            label: '2. Write users/uid (Firestore)',
            onPressed: _writeDocument,
          ),
          const SizedBox(height: 10),
          MyProgressButton(label: '3. Read it back', onPressed: _readDocument),
          const SizedBox(height: 10),
          MyProgressButton(
            label: '4. Sign out',
            kind: ButtonKind.secondary,
            onPressed: () async {
              final result = await _signOut();
              if (mounted) setState(() {});
              return result;
            },
          ),
          const SizedBox(height: 10),
          MyProgressButton(
            label: '5. Sign in again',
            kind: ButtonKind.secondary,
            onPressed: () async {
              final result = await _signIn();
              if (mounted) setState(() {});
              return result;
            },
          ),
          const SizedBox(height: 20),
          Text('Log', style: theme.textTheme.titleMedium),
          const SizedBox(height: 6),
          SelectableText(_log.isEmpty ? '(empty)' : _log),
        ],
      ),
    );
  }
}
