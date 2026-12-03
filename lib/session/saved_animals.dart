import 'package:flutter/foundation.dart';

/// In-memory list of saved animal ids (MVP, no backend).
class SavedAnimals extends ChangeNotifier {
  // Demo seed so the screen isn't empty at first. Use {} to start empty.
  final Set<String> _ids = {'felfel', 'nougat'};

  Set<String> get ids => Set.unmodifiable(_ids);

  bool isSaved(String id) => _ids.contains(id);

  void toggle(String id) {
    if (!_ids.remove(id)) _ids.add(id);
    notifyListeners();
  }
}

final savedAnimals = SavedAnimals();
