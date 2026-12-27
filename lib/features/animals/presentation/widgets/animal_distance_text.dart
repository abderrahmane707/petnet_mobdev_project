import 'package:flutter/widgets.dart';
import 'package:petnet_mobdev_project/features/animals/data/models/animal.dart';
import 'package:petnet_mobdev_project/l10n/app_localizations.dart';

/// Returns a localized distance label for [animal]:
/// - `''` when the distance is unknown (`!animal.hasDistance`).
/// - `"In your wilaya"` (localized) when `distanceKm == 0`.
/// - `"{n} km"` with one decimal below 10 km and an integer from 10 km.
String animalDistanceText(BuildContext context, Animal animal) {
  if (!animal.hasDistance) return '';
  final l10n = AppLocalizations.of(context)!;
  if (animal.distanceKm == 0) {
    return l10n.animal_in_your_wilaya;
  }
  final formatted = animal.distanceKm < 10
      ? animal.distanceKm.toStringAsFixed(1)
      : animal.distanceKm.round().toString();
  return l10n.animal_distance_km(formatted);
}
