// Test only: flutter run -t lib/dev/delete_data_test_main.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/account_data_service.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MaterialApp(home: _Page()));
}

class _Page extends StatefulWidget {
  const _Page();

  @override
  State<_Page> createState() => _PageState();
}

class _PageState extends State<_Page> {
  String _status = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            StreamBuilder<User?>(
              stream: FirebaseAuth.instance.authStateChanges(),
              builder: (_, s) =>
                  Text('Signed in as: ${s.data?.email ?? 'nobody'}'),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onLongPress: () async {
                setState(() => _status = 'Deleting...');
                final result = await AccountDataService().deleteMyData();
                if (mounted) setState(() => _status = result.message);
              },
              onPressed: () =>
                  setState(() => _status = 'Long press to confirm'),
              child: const Text('Delete my data'),
            ),
            const SizedBox(height: 16),
            Text(_status),
          ]),
        ),
      ),
    );
  }
}