import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image/image.dart' as img;
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
import 'package:petnet_mobdev_project/core/services/thumbnail_service.dart';
import 'package:petnet_mobdev_project/firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MaterialApp(home: CloudSeedScreen()));
}

class CloudSeedScreen extends StatefulWidget {
  const CloudSeedScreen({super.key});

  @override
  State<CloudSeedScreen> createState() => _CloudSeedScreenState();
}

class _CloudSeedScreenState extends State<CloudSeedScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String _log =
      'Ready to seed Firestore.\nSign in below first so security rules allow writes.';
  bool _busy = false;

  static const _demoAnimals = [
    ('seed_1', 'Rami', 'Dog', 'Crossbreed', 'Male', 'Medium', '2 years', 'Alger', false),
    ('seed_2', 'Nougat', 'Dog', 'Terrier Mix', 'Female', 'Small', '4 years', 'Oran', true),
    ('seed_3', 'Mina', 'Cat', 'Domestic Short Hair', 'Female', 'Small', '2 years', 'Alger', false),
    ('seed_4', 'Louna', 'Cat', 'Tabby', 'Female', 'Small', '8 months', 'Oran', true),
    ('seed_5', 'Felfel', 'Dog', 'Labrador Mix', 'Male', 'Large', '1 year', 'Blida', false),
    ('seed_6', 'Coco', 'Bird', 'Budgie', 'Male', 'Small', '6 months', 'Alger', false),
    ('seed_7', 'Peluche', 'Rabbit', 'Lionhead', 'Female', 'Small', '1 year', 'Constantine', false),
  ];

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _append(String msg) => setState(() => _log = '$_log\n$msg');

  Future<void> _signIn() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      _append('ERROR: Enter email and password.');
      return;
    }

    setState(() => _busy = true);
    try {
      final cred = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      _append('OK: Signed in as ${cred.user?.email}');
    } on FirebaseAuthException catch (e) {
      _append('ERROR signing in: ${e.code} - ${e.message}');
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _signOut() async {
    await FirebaseAuth.instance.signOut();
    _append('Signed out.');
  }

  /// Deletes existing seed_1_0..seed_7_0 photos (required because
  /// firestore.rules sets `allow update: if false` on animal_photos).
  Future<void> _deleteOldSeedPhotos() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _append('ERROR: Sign in first (Firebase Auth) before deleting.');
      return;
    }

    setState(() => _busy = true);
    final db = FirebaseFirestore.instance;
    final batch = db.batch();

    try {
      for (final a in _demoAnimals) {
        final (id, _, _, _, _, _, _, _, _) = a;
        final photoRef = db.collection(CloudPaths.animalPhotos).doc('${id}_0');
        batch.delete(photoRef);
      }
      await batch.commit();
      _append('OK: Deleted old seed photo docs.');
    } catch (e) {
      _append(
        'NOTE: Could not delete old photos ($e). '
        'If they belong to another uid, delete seed_1..seed_7 & seed_1_0..seed_7_0 '
        'in Firebase Console first.',
      );
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _seedAnimals() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _append('ERROR: Sign in first (Firebase Auth) before seeding.');
      return;
    }

    setState(() => _busy = true);
    final db = FirebaseFirestore.instance;

    try {
      // Step 1: Delete old photo docs so the new writes are CREATE (not UPDATE)
      final deleteBatch = db.batch();
      for (final a in _demoAnimals) {
        final (id, _, _, _, _, _, _, _, _) = a;
        deleteBatch.delete(
          db.collection(CloudPaths.animalPhotos).doc('${id}_0'),
        );
      }
      try {
        await deleteBatch.commit();
      } catch (_) {
        // Ignore if photos don't exist yet
      }

      // Step 2: Seed animals + compressed photos + thumbnails
      final batch = db.batch();
      for (final a in _demoAnimals) {
        final (id, name, species, breed, sex, size, age, wilaya, urgent) = a;
        final file = id == 'seed_7' ? 'snow' : name.toLowerCase();
        final data = await rootBundle.load('assets/images/$file.png');
        final raw =
            data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
        final decoded = img.decodeImage(raw)!;
        final full = img.encodeJpg(
          decoded.width > 800 ? img.copyResize(decoded, width: 800) : decoded,
          quality: 60,
        );
        final thumb = await buildThumbnail(raw);

        final docRef = db.collection(CloudPaths.animals).doc(id);
        batch.set(docRef, {
          CloudPaths.name: name,
          CloudPaths.species: species,
          CloudPaths.breed: breed,
          CloudPaths.sex: sex,
          CloudPaths.size: size,
          CloudPaths.ageLabel: age,
          CloudPaths.wilaya: wilaya,
          CloudPaths.location: '$wilaya, Algeria',
          CloudPaths.status: 'available',
          CloudPaths.isUrgent: urgent,
          CloudPaths.ownerId: user.uid,
          CloudPaths.ownerName: 'PetNet Seed Shelter',
          CloudPaths.shelterName: 'Refuge El Rifq',
          CloudPaths.photoCount: 1,
          CloudPaths.createdAt: FieldValue.serverTimestamp(),
          CloudPaths.updatedAt: FieldValue.serverTimestamp(),
          CloudPaths.thumb: Blob(thumb),
        });

        final photoRef = db.collection(CloudPaths.animalPhotos).doc('${id}_0');
        batch.set(photoRef, {
          CloudPaths.animalId: id,
          CloudPaths.ownerId: user.uid,
          CloudPaths.index: 0,
          CloudPaths.data: Blob(full),
        });
      }

      await batch.commit();
      _append('OK: Seeded 7 animals (with location) + 7 animal_photos docs.');
    } catch (e) {
      _append('ERROR seeding animals: $e');
    } finally {
      setState(() => _busy = false);
    }
  }

  Future<void> _seedDemoShelters() async {
    setState(() => _busy = true);
    final auth = FirebaseAuth.instance;
    final db = FirebaseFirestore.instance;

    final shelters = [
      ('shelter1@petnet.dz', 'PetNet123!', 'Refuge El Rifq', 'Alger', '0550000001'),
      ('shelter2@petnet.dz', 'PetNet123!', 'Paws of Oran', 'Oran', '0550000002'),
      ('shelter3@petnet.dz', 'PetNet123!', 'Blida Rescue', 'Blida', '0550000003'),
    ];

    try {
      for (final (email, password, name, wilaya, phone) in shelters) {
        try {
          final cred = await auth.createUserWithEmailAndPassword(
            email: email,
            password: password,
          );
          final uid = cred.user!.uid;

          await db.collection(CloudPaths.users).doc(uid).set({
            CloudPaths.name: name,
            CloudPaths.role: 'shelter',
            CloudPaths.wilaya: wilaya,
            CloudPaths.orgName: name,
            CloudPaths.about: 'Verified rescue shelter on PetNet.',
            CloudPaths.contactPhone: phone,
            CloudPaths.createdAt: FieldValue.serverTimestamp(),
          });

          await db
              .collection(CloudPaths.users)
              .doc(uid)
              .collection(CloudPaths.privateSub)
              .doc(CloudPaths.privateAccountDoc)
              .set({
            CloudPaths.email: email,
            CloudPaths.phone: phone,
          });

          _append('OK: Created shelter $email');
        } on FirebaseAuthException catch (e) {
          _append('SKIP ($email): ${e.code}');
        }
      }
    } catch (e) {
      _append('ERROR seeding shelters: $e');
    } finally {
      setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        final user = snapshot.data;
        return Scaffold(
          appBar: AppBar(title: const Text('Cloud Seed Tool (Day 2)')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  user == null
                      ? 'Not signed in'
                      : 'Signed in as: ${user.email} (${user.uid})',
                ),
                const SizedBox(height: 8),
                if (user == null) ...[
                  TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: 'Password',
                      border: OutlineInputBorder(),
                      isDense: true,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: _busy ? null : _signIn,
                    child: const Text('Sign In'),
                  ),
                ] else ...[
                  OutlinedButton(
                    onPressed: _busy ? null : _signOut,
                    child: const Text('Sign Out'),
                  ),
                ],
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _busy ? null : _seedAnimals,
                  child: const Text('Seed 7 Animals & Photos (with location)'),
                ),
                const SizedBox(height: 8),
                OutlinedButton(
                  onPressed: _busy ? null : _deleteOldSeedPhotos,
                  child: const Text('Delete Old Seed Photos'),
                ),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: _busy ? null : _seedDemoShelters,
                  child: const Text('Seed 3 Demo Shelter Accounts'),
                ),
                const SizedBox(height: 16),
                Expanded(child: SingleChildScrollView(child: Text(_log))),
              ],
            ),
          ),
        );
      },
    );
  }
}