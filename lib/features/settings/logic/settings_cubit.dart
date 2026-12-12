import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/services/notification_service.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';

import '../data/repositories/settings_repository.dart';
import 'settings_state.dart';

class SettingsCubit extends Cubit<SettingsState> {
  late final SettingsRepository _repo;

  SettingsCubit() : super(const SettingsState.loading()) {
    _repo = GetIt.I.isRegistered<SettingsRepository>()
        ? GetIt.I<SettingsRepository>()
        : SettingsRepository();
    load();
  }

  Future<void> load() async {
    try {
      final values = await _repo.loadAll();
      if (isClosed) return;
      emit(SettingsState(
        status: SettingsStatus.done,
        language: values['language'] ?? 'en',
        push: (values['push'] ?? 'true') == 'true',
        previews: (values['previews'] ?? 'true') == 'true',
        hasPlus: (values['has_plus'] ?? 'false') == 'true',
      ));
    } catch (e) {
      if (isClosed) return;
      emit(SettingsState(
        status: SettingsStatus.error,
        language: state.language,
        push: state.push,
        previews: state.previews,
        hasPlus: state.hasPlus,
        message: e.toString(),
      ));
    }
  }

  Future<ReturnResult> setLanguage(String code) async {
    final result = await _repo.setLanguage(code);
    if (result.state && !isClosed) emit(state.copyWith(language: code));
    return result;
  }

  Future<ReturnResult> setPush(bool value) async {
    final result = await _repo.setFlag('push', value);
    if (result.state && !isClosed) {
      emit(state.copyWith(push: value));
      // Push switch on = subscribed to the topic, off = unsubscribed.
      await NotificationService.instance.setTopicSubscribed(value);
    }
    return result;
  }

  Future<ReturnResult> setPreviews(bool value) async {
    final result = await _repo.setFlag('previews', value);
    if (result.state && !isClosed) emit(state.copyWith(previews: value));
    return result;
  }

  Future<ReturnResult> setHasPlus(bool value) async {
    final result = await _repo.setFlag('has_plus', value);
    if (result.state && !isClosed) emit(state.copyWith(hasPlus: value));
    return result;
  }
}