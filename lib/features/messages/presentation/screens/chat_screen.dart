import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';

import 'package:petnet_mobdev_project/core/services/external_launcher.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/coming_soon.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/core/widgets/state_views.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_image.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_state.dart';
import 'package:petnet_mobdev_project/features/organizations/data/directory_repository.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';
import 'messages_screen.dart';

/// Page 14 - Chat
class ChatScreen extends StatefulWidget {
  final String conversationId;
  final String peerUid;
  final String peerName;
  final Animal? animal;
  final bool fromMessages;

  const ChatScreen({
    super.key,
    this.conversationId = '',
    this.peerUid = '',
    this.peerName = '',
    this.animal,
    this.fromMessages = false,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  late final MessagesCubit _cubit;
  late String _conversationId;
  late String _peerName;
  String _threadTime = '';

  @override
  void initState() {
    super.initState();
    _cubit = context.read<MessagesCubit>();
    _conversationId = widget.conversationId;
    _peerName = widget.peerName;

    // Fallback when opened without arguments (for example from the legacy
    // NotificationsScreen shortcut that we do not modify in Day 4).
    if (_conversationId.isEmpty && _cubit.state.threads.isNotEmpty) {
      final first = _cubit.state.threads.first;
      _conversationId = first.id;
      if (_peerName.isEmpty) _peerName = first.name;
      _threadTime = first.time;
    } else if (_conversationId.isNotEmpty) {
      for (final thread in _cubit.state.threads) {
        if (thread.id == _conversationId) {
          if (_peerName.isEmpty) _peerName = thread.name;
          _threadTime = thread.time;
          break;
        }
      }
    }

    if (_conversationId.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _cubit.openThread(_conversationId);
      });
    }
  }

  @override
  void dispose() {
    if (_conversationId.isNotEmpty) {
      _cubit.closeThread(_conversationId);
    }
    _inputCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollCtrl.hasClients) return;
      _scrollCtrl.animateTo(
        _scrollCtrl.position.maxScrollExtent,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
      );
    });
  }

  void _backToMessages() {
    if (widget.fromMessages && Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MessagesScreen()),
      );
    }
  }

  Future<void> _sendDraft() async {
    final l10n = AppLocalizations.of(context)!;
    if (_conversationId.isEmpty) {
      MySnackBar.error(context, l10n.chat_send_failed);
      return;
    }

    final result = await _cubit.send(_conversationId, _inputCtrl.text);
    if (!mounted) return;
    if (result.state) {
      _inputCtrl.clear();
      _scrollToBottom();
    } else {
      MySnackBar.error(
        context,
        result.message.isNotEmpty ? result.message : l10n.chat_send_failed,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final animal = widget.animal;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(20, 12, 20, 10),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.chevron_left,
                    onTap: _backToMessages,
                  ),
                  Expanded(
                    child: Text(
                      _peerName,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  RoundIconButton(
                    icon: Icons.phone_outlined,
                    onTap: () async {
                      final l10n = AppLocalizations.of(context)!;
                      final peerUid = widget.peerUid.trim();
                      if (peerUid.isEmpty) {
                        MySnackBar.error(context, l10n.directory_no_phone);
                        return;
                      }
                      final directoryRepo =
                          GetIt.I.isRegistered<DirectoryRepository>()
                              ? GetIt.I<DirectoryRepository>()
                              : DirectoryRepository();
                      final phone = await directoryRepo.phoneForOwner(peerUid);
                      if (!context.mounted) return;
                      if (phone == null || phone.isEmpty) {
                        MySnackBar.error(context, l10n.directory_no_phone);
                        return;
                      }
                      final result = await callNumber(phone);
                      if (!result.state && context.mounted) {
                        MySnackBar.error(context, result.message);
                      }
                    },
                  ),
                ],
              ),
            ),

            // Animal context header card (shown only when an animal is provided)
            if (animal != null)
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 0, 20, 10),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AnimalDetailsScreen(animal: animal),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsetsDirectional.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                          child: AnimalImage(
                            animal: animal,
                            fit: BoxFit.cover,
                            width: 44,
                            height: 44,
                            iconSize: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                animal.name,
                                style: theme.textTheme.titleSmall,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                animal.shelterName,
                                style: theme.textTheme.bodySmall,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          size: 20,
                          color: AppColors.brown,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            const Divider(height: 1),

            // Chat bubbles
            Expanded(
              child: _conversationId.isEmpty
                  ? Center(
                      child: Text(
                        l10n.chat_empty,
                        style: theme.textTheme.bodySmall,
                      ),
                    )
                  : BlocConsumer<MessagesCubit, MessagesState>(
                      listenWhen: (prev, curr) =>
                          prev.messages.length != curr.messages.length ||
                          prev.activeThreadId != curr.activeThreadId,
                      listener: (_, state) {
                        _scrollToBottom();
                        if (_conversationId.isNotEmpty) {
                          for (final thread in state.threads) {
                            if (thread.id == _conversationId &&
                                thread.unread > 0) {
                              _cubit.markRead(_conversationId);
                              break;
                            }
                          }
                        }
                      },
                      builder: (context, state) {
                        if (state.status == MessagesStatus.loading &&
                            state.messages.isEmpty) {
                          return const LoadingStateView();
                        }

                        if (state.status == MessagesStatus.error &&
                            state.messages.isEmpty) {
                          return ErrorStateView(
                            message: state.message.isEmpty
                                ? l10n.chat_load_error
                                : state.message,
                            retryLabel: l10n.messages_retry,
                            onRetry: () => _cubit.openThread(_conversationId),
                          );
                        }

                        if (state.messages.isEmpty) {
                          return EmptyStateView(
                            icon: Icons.chat_bubble_outline,
                            title: l10n.chat_empty,
                          );
                        }

                        return ListView(
                          controller: _scrollCtrl,
                          padding: const EdgeInsetsDirectional.fromSTEB(
                            20,
                            16,
                            20,
                            16,
                          ),
                          children: [
                            Center(
                              child: Container(
                                padding: const EdgeInsetsDirectional.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.surfaceDim,
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.pill),
                                ),
                                child: Text(
                                  _threadTime.isEmpty
                                      ? l10n.chat_today
                                      : _threadTime,
                                  style: theme.textTheme.labelSmall,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            for (final msg in state.messages) ...[
                              _Bubble(message: msg),
                              const SizedBox(height: 10),
                            ],
                          ],
                        );
                      },
                    ),
            ),

            // Input bar
            Container(
              padding: const EdgeInsetsDirectional.fromSTEB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: AppColors.background,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.add,
                    onTap: () => comingSoon(context, l10n.chat_attachments),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendDraft(),
                      style: theme.textTheme.bodyMedium,
                      decoration: InputDecoration(
                        hintText: l10n.chat_input_hint,
                        contentPadding: const EdgeInsetsDirectional.symmetric(
                          horizontal: 14,
                          vertical: 11,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Material(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      onTap: _sendDraft,
                      child: const SizedBox(
                        width: 44,
                        height: 44,
                        child: Icon(
                          Icons.send_rounded,
                          color: AppColors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  final ChatMessage message;

  const _Bubble({required this.message});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isMe = message.isMine;

    return Align(
      alignment:
          isMe ? AlignmentDirectional.centerEnd : AlignmentDirectional.centerStart,
      child: Column(
        crossAxisAlignment:
            isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * 0.74,
            ),
            child: Container(
              padding: const EdgeInsetsDirectional.symmetric(
                horizontal: 14,
                vertical: 11,
              ),
              decoration: BoxDecoration(
                color: isMe ? AppColors.primary : AppColors.surface,
                borderRadius: BorderRadiusDirectional.only(
                  topStart: const Radius.circular(AppRadius.lg),
                  topEnd: const Radius.circular(AppRadius.lg),
                  bottomStart: Radius.circular(isMe ? AppRadius.lg : 4),
                  bottomEnd: Radius.circular(isMe ? 4 : AppRadius.lg),
                ),
                border: isMe ? null : Border.all(color: AppColors.border),
              ),
              child: Text(
                message.text,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isMe ? AppColors.white : AppColors.textPrimary,
                ),
              ),
            ),
          ),
          if (message.time.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              message.time,
              style: theme.textTheme.labelSmall?.copyWith(fontSize: 10),
            ),
          ],
        ],
      ),
    );
  }
}
