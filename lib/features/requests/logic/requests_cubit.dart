import 'dart:async';

import 'package:petnet_mobdev_project/core/services/sync/requests_sync.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';

import '../data/models/request_item.dart';
import '../data/repositories/requests_repository.dart';
import 'requests_state.dart';

class RequestsCubit extends Cubit<RequestsState> {
  late final RequestsRepository _repo;

  RequestsCubit() : super(const RequestsState.loading()) {
    _repo = GetIt.I.isRegistered<RequestsRepository>()
        ? GetIt.I<RequestsRepository>()
        : RequestsRepository();
    // Reload when the cloud changes a request.
    _sync = RequestsSync.instance.changes.listen((_) => load());
    load();
  }

  StreamSubscription<void>? _sync;

  @override
  Future<void> close() {
    _sync?.cancel();
    return super.close();
  }

  Future<void> load() async {
    emit(RequestsState(
      status: RequestsStatus.loading,
      received: state.received,
      sent: state.sent,
    ));
    try {
      final received = await _repo.received();
      final sent = await _repo.sent();
      if (isClosed) return;
      emit(RequestsState(
        status: RequestsStatus.done,
        received: received,
        sent: sent,
      ));
    } catch (e) {
      if (isClosed) return;
      emit(RequestsState(
        status: RequestsStatus.error,
        received: state.received,
        sent: state.sent,
        message: e.toString(),
      ));
    }
  }

  Future<ReturnResult> answer(String id, String status) async {
    final result = await _repo.setStatus(id, status);
    if (result.state && !isClosed) await load();
    return result;
  }

  Future<ReturnResult> addSent({
    required String animalId,
    required String animalName,
    required String shelterName,
    required String type,
    String message = '',
  }) async {
    final request = RequestItem(
      id: 's${DateTime.now().millisecondsSinceEpoch}',
      animalId: animalId,
      animalName: animalName,
      requesterName: shelterName,
      type: type,
      status: 'pending',
      message: message,
      direction: 'sent',
      date: 'Today',
    );
    final result = await _repo.addSent(request);
    if (result.state && !isClosed) await load();
    return result;
  }
}