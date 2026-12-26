import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:petnet_mobdev_project/core/constants/cloud_paths.dart';

/// Avatar of the person who posted an animal, read from `users/{ownerId}`.
/// Shows [fallback] while loading, offline, or when there is no picture.
class OwnerAvatar extends StatefulWidget {
  const OwnerAvatar({super.key, required this.ownerId, required this.fallback});

  final String? ownerId;
  final Widget fallback;

  @override
  State<OwnerAvatar> createState() => _OwnerAvatarState();
}

class _OwnerAvatarState extends State<OwnerAvatar> {
  late final Future<Blob?> _avatar = _load();

  Future<Blob?> _load() async {
    final id = widget.ownerId;
    if (id == null || id.isEmpty) return null;
    try {
      final doc = await FirebaseFirestore.instance
          .collection(CloudPaths.users)
          .doc(id)
          .get();
      final value = doc.data()?[CloudPaths.avatar];
      return value is Blob ? value : null;
    } catch (_) {
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Blob?>(
      future: _avatar,
      builder: (context, snapshot) {
        final blob = snapshot.data;
        if (blob == null) return widget.fallback;
        return ClipOval(
          child: Image.memory(
            blob.bytes,
            width: 44,
            height: 44,
            fit: BoxFit.cover,
          ),
        );
      },
    );
  }
}