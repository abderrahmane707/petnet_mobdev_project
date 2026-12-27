import 'dart:math' as math;

import 'package:petnet_mobdev_project/core/constants/wilaya_coordinates.dart';
import 'package:petnet_mobdev_project/core/constants/wilayas.dart';

const double _earthRadiusKm = 6371.0088;

final Map<String, ({double lat, double lng})> _normalizedCoordinates = {
  for (final entry in kWilayaCoordinates.entries)
    _normalizeWilaya(entry.key): entry.value,
};

final Map<String, String> _normalizedWilayaNames = {
  for (final wilaya in kWilayas) _normalizeWilaya(wilaya): wilaya,
};

String _normalizeWilaya(String value) {
  final lower = value.trim().toLowerCase();
  const accents = <String, String>{
    'é': 'e',
    'è': 'e',
    'ê': 'e',
    'ë': 'e',
    'à': 'a',
    'â': 'a',
    'ä': 'a',
    'î': 'i',
    'ï': 'i',
    'ô': 'o',
    'ö': 'o',
    'û': 'u',
    'ù': 'u',
    'ü': 'u',
    'ç': 'c',
  };
  final buffer = StringBuffer();
  for (final rune in lower.runes) {
    final ch = String.fromCharCode(rune);
    buffer.write(accents[ch] ?? ch);
  }
  return buffer.toString();
}

double _degToRad(double degrees) => degrees * (math.pi / 180.0);

/// Returns the great-circle (haversine) distance in km between two Algerian
/// wilaya capitals, rounded to one decimal place.
///
/// - Returns `0` when both names normalize to the same known wilaya.
/// - Returns `null` when either name is `null`, empty, or unknown.
/// - Compares names after trimming, lowercasing, and stripping common French
///   accents (e.g. `"Béjaïa"` matches `"Bejaia"`).
double? distanceBetweenWilayas(String? a, String? b) {
  if (a == null || b == null) return null;
  final normA = _normalizeWilaya(a);
  final normB = _normalizeWilaya(b);
  if (normA.isEmpty || normB.isEmpty) return null;

  final coordA = _normalizedCoordinates[normA];
  final coordB = _normalizedCoordinates[normB];
  if (coordA == null || coordB == null) return null;

  if (normA == normB) return 0;

  final dLat = _degToRad(coordB.lat - coordA.lat);
  final dLng = _degToRad(coordB.lng - coordA.lng);
  final lat1 = _degToRad(coordA.lat);
  final lat2 = _degToRad(coordB.lat);

  final sinHalfLat = math.sin(dLat / 2);
  final sinHalfLng = math.sin(dLng / 2);
  final h = sinHalfLat * sinHalfLat +
      math.cos(lat1) * math.cos(lat2) * sinHalfLng * sinHalfLng;
  final clamped = h.clamp(0.0, 1.0);
  final c = 2 * math.atan2(math.sqrt(clamped), math.sqrt(1 - clamped));
  final km = _earthRadiusKm * c;

  return (km * 10).roundToDouble() / 10;
}

/// Extracts the canonical wilaya name (from `kWilayas`) from a free-text
/// [location] string such as `"El Biar, Alger"` or `"Oran"`.
///
/// Splits on commas, checks tokens from last to first using the same
/// normalization as [distanceBetweenWilayas], and returns the canonical name
/// of the first match, or `null` if none match.
String? wilayaFromLocation(String? location) {
  if (location == null || location.trim().isEmpty) return null;
  final tokens = location.split(',');
  for (var i = tokens.length - 1; i >= 0; i--) {
    final normalized = _normalizeWilaya(tokens[i]);
    if (normalized.isEmpty) continue;
    final canonical = _normalizedWilayaNames[normalized];
    if (canonical != null) return canonical;
  }
  return null;
}
