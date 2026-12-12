import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:petnet_mobdev_project/core/services/image_storage_service.dart';
import 'package:petnet_mobdev_project/core/widgets/my_snack_bar.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_cubit.dart';
import 'package:petnet_mobdev_project/features/messages/logic/messages_state.dart';
import 'package:petnet_mobdev_project/core/theme/app_colors.dart';
import 'package:petnet_mobdev_project/core/theme/app_theme.dart';
import 'package:petnet_mobdev_project/core/widgets/coming_soon.dart';
import 'package:petnet_mobdev_project/core/widgets/round_icon_button.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/screens/animal_details_screen.dart';
import 'messages_screen.dart';

/// Page 14 - Chat
class ChatScreen extends StatefulWidget {
  final ConversationThread? thread;
  final Animal? animal;
  final bool fromMessages;

  const ChatScreen({
    super.key,
    this.thread,
    this.animal,
    this.fromMessages = false,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _inputCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();
  late ConversationThread _thread;

  @override
  void initState() {
    super.initState();
    final existingThreads = context.read<MessagesCubit>().state.threads;
    _thread = widget.thread ??
        (existingThreads.isNotEmpty
            ? existingThreads.first
            : const ConversationThread(
                id: 'c1',
                name: 'Refuge El Rifq',
                avatar: 'assets/images/rami.png',
                lastMessage: '',
                time: 'Today',
                unread: false,
              ));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      context.read<MessagesCubit>().openThread(_thread.id);
    });
  }

  @override
  void dispose() {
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
    final result = await context.read<MessagesCubit>().send(
          _thread.id,
          _inputCtrl.text,
          recipientName: _thread.name,
          avatar: _thread.avatar,
        );
    if (!mounted) return;
    if (result.state) {
      _inputCtrl.clear();
      _scrollToBottom();
    } else {
      MySnackBar.error(context, result.message);
    }
  }

  Animal? _resolveAnimal(List<Animal> animals) {
    if (widget.animal != null) return widget.animal;
    for (final a in animals) {
      if (a.image == _thread.avatar) return a;
    }
    for (final a in animals) {
      if (a.shelterName.toLowerCase() == _thread.name.toLowerCase()) return a;
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final animals = context.watch<AnimalsCubit>().state.animals;
    final animal = _resolveAnimal(animals);

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 10),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.chevron_left,
                    onTap: _backToMessages,
                  ),
                  Expanded(
                    child: Text(
                      _thread.name,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleLarge,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  RoundIconButton(
                    icon: Icons.phone_outlined,
                    onTap: () => comingSoon(context, 'Call'),
                  ),
                ],
              ),
            ),

            // Animal context header card (when linked)
            if (animal != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AnimalDetailsScreen(animal: animal),
                    ),
                  ),
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                          child: SizedBox(
                            width: 44,
                            height: 44,
                            child: animal.image.isEmpty
                                ? Container(
                                    color: AppColors.surfaceDim,
                                    child: const Icon(
                                      Icons.pets,
                                      size: 22,
                                      color: AppColors.brown,
                                    ),
                                  )
                                : Image(
                                    image: ImageStorageService.provider(
                                        animal.image),
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, _, _) => Container(
                                      color: AppColors.surfaceDim,
                                      child: const Icon(
                                        Icons.pets,
                                        size: 22,
                                        color: AppColors.brown,
                                      ),
                                    ),
                                  ),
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
              child: BlocConsumer<MessagesCubit, MessagesState>(
                listenWhen: (prev, curr) =>
                    prev.messages.length != curr.messages.length ||
                    prev.activeThreadId != curr.activeThreadId,
                listener: (_, _) => _scrollToBottom(),
                builder: (context, state) {
                  if (state.status == MessagesStatus.loading &&
                      state.messages.isEmpty) {
                    return const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary),
                    );
                  }

                  if (state.status == MessagesStatus.error &&
                      state.messages.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              state.message.isEmpty
                                  ? 'Could not load messages.'
                                  : state.message,
                              textAlign: TextAlign.center,
                              style: theme.textTheme.bodyMedium,
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton(
                              onPressed: () => context
                                  .read<MessagesCubit>()
                                  .openThread(_thread.id),
                              child: const Text('Try again'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  if (state.messages.isEmpty) {
                    return Center(
                      child: Text(
                        'No messages yet. Say hello!',
                        style: theme.textTheme.bodySmall,
                      ),
                    );
                  }

                  return ListView(
                    controller: _scrollCtrl,
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
                    children: [
                      Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceDim,
                            borderRadius: BorderRadius.circular(AppRadius.pill),
                          ),
                          child: Text(
                            _thread.time.isEmpty ? 'Today' : _thread.time,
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
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: const BoxDecoration(
                color: AppColors.background,
                border: Border(top: BorderSide(color: AppColors.border)),
              ),
              child: Row(
                children: [
                  RoundIconButton(
                    icon: Icons.add,
                    onTap: () => comingSoon(context, 'Attachments'),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: _inputCtrl,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _sendDraft(),
                      style: theme.textTheme.bodyMedium,
                      decoration: const InputDecoration(
                        hintText: 'Write a message...',
                        contentPadding: EdgeInsets.symmetric(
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

    return Column(
      crossAxisAlignment:
          isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.sizeOf(context).width * 0.74,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
            decoration: BoxDecoration(
              color: isMe ? AppColors.primary : AppColors.surface,
              borderRadius: BorderRadius.only(
                topLeft: const Radius.circular(AppRadius.lg),
                topRight: const Radius.circular(AppRadius.lg),
                bottomLeft: Radius.circular(isMe ? AppRadius.lg : 4),
                bottomRight: Radius.circular(isMe ? 4 : AppRadius.lg),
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
    );
  }
}
