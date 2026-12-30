import 'dart:async';

import 'package:petnet_mobdev_project/features/animals/data/animals_sync.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:petnet_mobdev_project/core/utils/return_result.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/features/profile/data/repositories/profile_repository.dart';

import '../data/models/my_animal_item.dart';
import '../data/repositories/my_animals_repository.dart';
import 'my_animals_state.dart';

class MyAnimalsCubit extends Cubit<MyAnimalsState> {
  late final MyAnimalsRepository _repo;
  late final ProfileRepository _profile;

  MyAnimalsCubit() : super(const MyAnimalsState.loading()) {
    _repo = GetIt.I.isRegistered<MyAnimalsRepository>()
        ? GetIt.I<MyAnimalsRepository>()
        : MyAnimalsRepository();
    _profile = GetIt.I.isRegistered<ProfileRepository>()
        ? GetIt.I<ProfileRepository>()
        : ProfileRepository();
    // Reload when another phone or the console changes a listing.
    _sync = AnimalsSync.instance.changes.listen((_) => load());
    load();
  }

  StreamSubscription<void>? _sync;

  @override
  Future<void> close() {
    _sync?.cancel();
    return super.close();
  }

  Future<void> load() async {
    emit(MyAnimalsState(status: MyAnimalsStatus.loading, items: state.items));
    try {
      final user = await _profile.current();
      final List<MyAnimalItem> items = (user == null || user.id.isEmpty)
          ? const <MyAnimalItem>[]
          : await _repo.listMine(user.id);
      if (isClosed) return;
      emit(MyAnimalsState(status: MyAnimalsStatus.done, items: items));
    } catch (e) {
      if (isClosed) return;
      emit(MyAnimalsState(
        status: MyAnimalsStatus.error,
        items: state.items,
        message: e.toString(),
      ));
    }
  }

  /// Validates and inserts for the current user. Show result.message in a
  /// snackbar (MyProgressButton does it for you).
  Future<ReturnResult> add(Animal animal) async {
    final user = await _profile.current();
    if (user == null || user.id.isEmpty) {
      return const ReturnResult.fail('Sign in first');
    }
    final result = await _repo.insert(
      animal,
      ownerId: user.id,
      ownerName: user.name,
    );
    if (result.state && !isClosed) await load();
    return result;
  }

  Future<ReturnResult> remove(String animalId) async {
    final user = await _profile.current();
    if (user == null || user.id.isEmpty) {
      return const ReturnResult.fail('Sign in first');
    }
    final result = await _repo.delete(animalId, ownerId: user.id);
    if (result.state && !isClosed) await load();
    return result;
  }
}