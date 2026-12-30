import 'my_animal_item.dart';

/// Every number shown on the dashboard and profiles comes from here.
class ListingStats {
  ListingStats(this.items, {DateTime? now}) : now = now ?? DateTime.now();

  final List<MyAnimalItem> items;
  final DateTime now;

  /// Same rule as the posting limit: adopted listings do not count.
  List<MyAnimalItem> get activeItems => items
      .where((a) => a.status != 'adopted' && a.status != 'deleted')
      .toList();

  int get total => items.where((a) => a.status != 'deleted').length;
  int get active => activeItems.length;
  int get available => items.where((a) => a.status == 'available').length;
  int get adopted => items.where((a) => a.status == 'adopted').length;

  /// Adopted in the last 30 days (by the date of the last update).
  int get placedThisMonth {
    final since =
        now.subtract(const Duration(days: 30)).millisecondsSinceEpoch;
    return items
        .where((a) => a.status == 'adopted' && (a.updatedAt ?? 0) >= since)
        .length;
  }
}
