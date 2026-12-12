import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/messages/data/messages_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'messages_state.dart';

class MessagesCubit extends Cubit<MessagesState> {
  final MessagesRepository _repository;

  MessagesCubit({MessagesRepository? repository})
      : _repository = repository ?? GetIt.I<MessagesRepository>(),
        super(const MessagesState());

  Future<void> loadThreads() async {
    emit(state.copyWith(status: MessagesStatus.loading, message: ''));
    try {
      final threads = await _repository.threads();
      if (isClosed) return;
      emit(state.copyWith(
        status: MessagesStatus.done,
        threads: threads,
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
    } catch (_) {
      if (isClosed) return;
      emit(state.copyWith(
        status: MessagesStatus.error,
        message: 'Could not load messages.',
      ));
    }
  }

  Future<ReturnResult> send(
    String threadId,
    String text, {
    String? recipientName,
    String? avatar,
  }) async {
    final result = await _repository.send(
      threadId,
      text,
      recipientName: recipientName,
      avatar: avatar,
    );
    if (result.state) {
      try {
        final messages = await _repository.messages(threadId);
        final threads = await _repository.threads();
        if (!isClosed) {
          emit(state.copyWith(
            status: MessagesStatus.done,
            messages: messages,
            threads: threads,
            activeThreadId: threadId,
            message: '',
          ));
        }
      } catch (_) {}
    }
    return result;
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

  Future<ConversationThread> resolveThreadForRecipient(
    String name, {
    String avatar = 'assets/images/profile.png',
  }) {
    return _repository.findOrBuildThread(name, avatar: avatar);
  }
}
