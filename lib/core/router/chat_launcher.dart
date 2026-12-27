import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/presentation/screens/chat_screen.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Opens or creates a Firestore conversation with [peerUid] and navigates to
/// [ChatScreen].
///
/// Shows an error snackbar when the user is signed out or attempts to chat with
/// themselves (when `resolveThreadForRecipient` returns `null`).
Future<void> openChatWith(
  BuildContext context, {
  required String peerUid,
  required String peerName,
  Animal? animal,
}) async {
  final l10n = AppLocalizations.of(context);
  final navigator = Navigator.of(context);
  final conversationId = await context
      .read<MessagesCubit>()
      .resolveThreadForRecipient(peerUid: peerUid, peerName: peerName);
  if (!context.mounted) return;
  if (conversationId == null || conversationId.isEmpty) {
    MySnackBar.error(
      context,
      l10n?.chat_open_failed ?? 'Sign in to chat, or choose another user.',
    );
    return;
  }

  navigator.push(
    MaterialPageRoute(
      builder: (_) => ChatScreen(
        conversationId: conversationId,
        peerUid: peerUid.trim(),
        peerName: peerName.trim(),
        animal: animal,
      ),
    ),
  );
}
