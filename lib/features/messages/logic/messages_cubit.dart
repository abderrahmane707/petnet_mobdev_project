import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/messages/data/conversations_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_sync.dart';
import 'messages_state.dart';

class MessagesCubit extends Cubit<MessagesState> {
  static const Duration _syncDebounce = Duration(milliseconds: 300);

  final MessagesRepository _repository;
  final ConversationsRepository _conversationsRepository;
  StreamSubscription<void>? _syncSub;
  Timer? _debounceTimer;

  MessagesCubit({
    MessagesRepository? repository,
    ConversationsRepository? conversationsRepository,
  })  : _repository = repository ?? GetIt.I<MessagesRepository>(),
        _conversationsRepository = conversationsRepository ??
            (GetIt.I.isRegistered<ConversationsRepository>()
                ? GetIt.I<ConversationsRepository>()
                : ConversationsRepository()),
        super(const MessagesState()) {
    _syncSub = MessagesSync.instance.changes.listen((_) {
      _debounceTimer?.cancel();
      _debounceTimer = Timer(_syncDebounce, () {
        if (!isClosed) {
          _reloadQuietly();
        }
      });
    });
  }

  Future<void> loadThreads() async {
    emit(state.copyWith(status: MessagesStatus.loading, message: ''));
    try {
      final threads = await _repository.threads();
      final unreadTotal = await _repository.unreadTotal();
      if (isClosed) return;
      emit(state.copyWith(
        status: MessagesStatus.done,
        threads: threads,
        unreadTotal: unreadTotal,
        message: '',
      ));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(
        status: MessagesStatus.error,
        message: 'Could not load conversations.',
      ));
    }
  }

  Future<void> openThread(String id) async {
    emit(state.copyWith(
      status: MessagesStatus.loading,
      activeThreadId: id,
      messages: const [],
      message: '',
    ));
    try {
      final messages = await _repository.messages(id);
      if (isClosed) return;
      emit(state.copyWith(
        status: MessagesStatus.done,
        messages: messages,
        activeThreadId: id,
        message: '',
      ));
      unawaited(markRead(id));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(
        status: MessagesStatus.error,
        message: 'Could not load messages.',
      ));
    }
  }

  void closeThread(String id) {
    if (state.activeThreadId == id) {
      emit(state.copyWith(activeThreadId: null, messages: const []));
    }
  }

  Future<ReturnResult> send(String threadId, String text) {
    return _conversationsRepository.send(threadId, text);
  }

  Future<String?> resolveThreadForRecipient({
    required String peerUid,
    required String peerName,
  }) {
    return _conversationsRepository.openWith(peerUid, peerName);
  }

  Future<ReturnResult> markRead(String threadId) async {
    final trimmedId = threadId.trim();
    if (trimmedId.isEmpty) {
      return const ReturnResult.fail(
        'Invalid conversation id.',
        code: 'conv_id_invalid',
      );
    }

    var changed = false;
    final updatedThreads = state.threads.map((thread) {
      if (thread.id == trimmedId && thread.unread > 0) {
        changed = true;
        return thread.copyWith(unread: 0);
      }
      return thread;
    }).toList();

    if (changed && !isClosed) {
      final total = updatedThreads.fold<int>(0, (sum, t) => sum + t.unread);
      emit(state.copyWith(threads: updatedThreads, unreadTotal: total));
    }

    return _conversationsRepository.markRead(trimmedId);
  }

  Future<void> _reloadQuietly() async {
    try {
      final threads = await _repository.threads();
      final unreadTotal = await _repository.unreadTotal();
      final activeId = state.activeThreadId;
      final messages =
          activeId == null ? state.messages : await _repository.messages(activeId);
      if (isClosed) return;

      emit(state.copyWith(
        status: MessagesStatus.done,
        threads: threads,
        messages: messages,
        unreadTotal: unreadTotal,
        message: '',
      ));

      if (activeId != null) {
        for (final thread in threads) {
          if (thread.id == activeId && thread.unread > 0) {
            unawaited(markRead(activeId));
            break;
          }
        }
      }
    } catch (_) {
      // Keep the current cached state if a background reload fails.
    }
  }

  Future<void> loadNotifications() async {
    emit(state.copyWith(status: MessagesStatus.loading, message: ''));
    try {
      final notifications = await _repository.notifications();
      if (isClosed) return;
      emit(state.copyWith(
        status: MessagesStatus.done,
        notifications: notifications,
        message: '',
      ));
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(
        status: MessagesStatus.error,
        message: 'Could not load notifications.',
      ));
    }
  }

  @override
  Future<void> close() async {
    _debounceTimer?.cancel();
    await _syncSub?.cancel();
    return super.close();
  }
}
