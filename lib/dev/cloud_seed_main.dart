import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';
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
  String _log =
      'Ready to seed Firestore.\nSign in first so security rules allow writes.';
  bool _busy = false;

  void _append(String msg) => setState(() => _log = '$_log\n$msg');

  Future<void> _seedAnimals() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      _append('ERROR: Sign in first (Firebase Auth) before seeding.');
      return;
    }

    setState(() => _busy = true);
    final db = FirebaseFirestore.instance;
    final batch = db.batch();

    // Minimal placeholder 1x1 PNG bytes for seed
    final placeholderThumb = Uint8List.fromList([
      0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A, 0x00, 0x00, 0x00, 0x0D,
      0x49, 0x48, 0x44, 0x52, 0x00, 0x00, 0x00, 0x01, 0x00, 0x00, 0x00, 0x01,
      0x08, 0x06, 0x00, 0x00, 0x00, 0x1F, 0x15, 0xC4, 0x89, 0x00, 0x00, 0x00,
      0x0A, 0x49, 0x44, 0x41, 0x54, 0x78, 0x9C, 0x63, 0x00, 0x01, 0x00, 0x00,
      0x05, 0x00, 0x01, 0x0D, 0x0A, 0x2D, 0xB4, 0x00, 0x00, 0x00, 0x00, 0x49,
      0x45, 0x4E, 0x44, 0xAE, 0x42, 0x60, 0x82,
    ]);

    final demoAnimals = [
      ('seed_1', 'Rami', 'Dog', 'Crossbreed', 'Male', 'Medium', '2 years', 'Alger', false),
      ('seed_2', 'Nougat', 'Dog', 'Terrier Mix', 'Female', 'Small', '4 years', 'Oran', true),
      ('seed_3', 'Mina', 'Cat', 'Domestic Short Hair', 'Female', 'Small', '2 years', 'Alger', false),
      ('seed_4', 'Louna', 'Cat', 'Tabby', 'Female', 'Small', '8 months', 'Oran', true),
      ('seed_5', 'Felfel', 'Dog', 'Labrador Mix', 'Male', 'Large', '1 year', 'Blida', false),
      ('seed_6', 'Coco', 'Bird', 'Budgie', 'Male', 'Small', '6 months', 'Alger', false),
      ('seed_7', 'Peluche', 'Rabbit', 'Lionhead', 'Female', 'Small', '1 year', 'Constantine', false),
    ];

    try {
      for (final a in demoAnimals) {
        final (id, name, species, breed, sex, size, age, wilaya, urgent) = a;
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
          CloudPaths.thumb: Blob(placeholderThumb),
          CloudPaths.createdAt: FieldValue.serverTimestamp(),
          CloudPaths.updatedAt: FieldValue.serverTimestamp(),
        });

        final photoRef = db.collection(CloudPaths.animalPhotos).doc('${id}_0');
        batch.set(photoRef, {
          CloudPaths.animalId: id,
          CloudPaths.ownerId: user.uid,
          CloudPaths.index: 0,
          CloudPaths.data: Blob(placeholderThumb),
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

          // Public profile (no 'verified' field so security rules allow create)
          await db.collection(CloudPaths.users).doc(uid).set({
            CloudPaths.name: name,
            CloudPaths.role: 'shelter',
            CloudPaths.wilaya: wilaya,
            CloudPaths.orgName: name,
            CloudPaths.about: 'Verified rescue shelter on PetNet.',
            CloudPaths.contactPhone: phone,
            CloudPaths.createdAt: FieldValue.serverTimestamp(),
          });

          // Private account doc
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
    final user = FirebaseAuth.instance.currentUser;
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
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _busy ? null : _seedAnimals,
              child: const Text('Seed 7 Animals & Photos (with location)'),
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
  }
}