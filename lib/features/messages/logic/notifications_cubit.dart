import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/services/notification_service.dart';
import 'package:petnet_mobdev_project/core/services/sync/notifications_sync.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/messages/data/notifications_repository.dart';
import 'package:petnet_mobdev_project/features/messages/data/models/message_models.dart';
import 'notifications_state.dart';

class NotificationsCubit extends Cubit<NotificationsState> {
  late final NotificationsRepository _repo;
  StreamSubscription<void>? _sub;
  StreamSubscription<void>? _cloudSub;

  NotificationsCubit() : super(const NotificationsState.loading()) {
    _repo = GetIt.I.isRegistered<NotificationsRepository>()
        ? GetIt.I<NotificationsRepository>()
        : NotificationsRepository();
    // A push message was just saved: refresh the list.
    _sub = NotificationService.instance.onSaved.listen((_) => load());
    _cloudSub = NotificationsSync.instance.changes.listen((_) => load());
    load();
  }

 
Future<void> load() async {
  emit(NotificationsState.loading(items: state.items));

  try {
    final items = await _repo.all();

    if (isClosed) return;

    emit(NotificationsState.done(items: items));
  } catch (e) {
    if (isClosed) return;

    emit(
      NotificationsState.error(
        message: e.toString(),
        items: state.items,
      ),
    );
  }
}


  Future<ReturnResult> markRead(String id) async {
    final result = await _repo.markRead(id);
    if (result.state && !isClosed) await load();
    return result;
  }

  Future<ReturnResult> markAllRead() async {
    final result = await _repo.markAllRead();
    if (result.state && !isClosed) await load();
    return result;
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    _cloudSub?.cancel();
    return super.close();
  }
}