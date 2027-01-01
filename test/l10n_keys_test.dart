// Protects localization integrity across app_en.arb, app_fr.arb, and
// app_ar.arb: identical message key sets, no duplicates, no empty values,
// matching placeholders, and matching ICU plural/select structures.

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const List<String> _locales = ['en', 'fr', 'ar'];

List<String> _findDuplicateTopLevelKeys(String rawJson) {
  final seen = <String>{};
  final duplicates = <String>[];
  var depth = 0;
  var inString = false;
  var escaped = false;
  var expectingKey = false;
  var currentIsKey = false;
  final buf = StringBuffer();

  for (var i = 0; i < rawJson.length; i++) {
    final ch = rawJson[i];
    if (inString) {
      if (escaped) {
        if (currentIsKey) buf.write(ch);
        escaped = false;
        continue;
      }
      if (ch == r'\') {
        if (currentIsKey) buf.write(ch);
        escaped = true;
        continue;
      }
      if (ch == '"') {
        inString = false;
        if (currentIsKey) {
          final key = buf.toString();
          if (!seen.add(key)) {
            duplicates.add(key);
          }
          currentIsKey = false;
          expectingKey = false;
        }
        buf.clear();
        continue;
      }
      if (currentIsKey) buf.write(ch);
      continue;
    }

    if (ch == '"') {
      inString = true;
      currentIsKey = depth == 1 && expectingKey;
      buf.clear();
    } else if (ch == '{') {
      depth++;
      if (depth == 1) expectingKey = true;
    } else if (ch == '}') {
      depth--;
    } else if (ch == ',' && depth == 1) {
      expectingKey = true;
    } else if (ch == ':' && depth == 1) {
      expectingKey = false;
    }
  }

  return duplicates;
}

({Set<String> placeholders, Set<String> icuKinds}) _parseIcuMessage(
  String text,
) {
  final placeholders = <String>{};
  final icuKinds = <String>{};

  void scan(String s) {
    var i = 0;
    while (i < s.length) {
      if (s[i] != '{') {
        i++;
        continue;
      }
      var depth = 0;
      var j = i;
      while (j < s.length) {
        if (s[j] == '{') {
          depth++;
        } else if (s[j] == '}') {
          depth--;
          if (depth == 0) break;
        }
        j++;
      }
      if (j >= s.length) break;

      final inner = s.substring(i + 1, j);
      final icuMatch = RegExp(
        r'^\s*([A-Za-z_][A-Za-z0-9_]*)\s*,\s*(plural|select|selectordinal)\s*,([\s\S]*)$',
      ).firstMatch(inner);
      if (icuMatch != null) {
        placeholders.add(icuMatch.group(1)!);
        icuKinds.add(icuMatch.group(2)!);
        final branches = icuMatch.group(3)!;
        var k = 0;
        while (k < branches.length) {
          if (branches[k] != '{') {
            k++;
            continue;
          }
          var bDepth = 0;
          var m = k;
          while (m < branches.length) {
            if (branches[m] == '{') {
              bDepth++;
            } else if (branches[m] == '}') {
              bDepth--;
              if (bDepth == 0) break;
            }
            m++;
          }
          if (m >= branches.length) break;
          scan(branches.substring(k + 1, m));
          k = m + 1;
        }
      } else {
        final nameMatch =
            RegExp(r'^\s*([A-Za-z_][A-Za-z0-9_]*)\s*$').firstMatch(inner);
        if (nameMatch != null) {
          placeholders.add(nameMatch.group(1)!);
        }
      }
      i = j + 1;
    }
  }

  scan(text);
  return (placeholders: placeholders, icuKinds: icuKinds);
}

void main() {
  test('app_en.arb, app_fr.arb, and app_ar.arb stay in parity', () {
    final errors = <String>[];
    final messages = <String, Map<String, String>>{};

    for (final locale in _locales) {
      final path = 'lib/l10n/app_$locale.arb';
      final file = File(path);
      expect(file.existsSync(), isTrue, reason: 'Missing file: $path');

      final raw = file.readAsStringSync();
      for (final key in _findDuplicateTopLevelKeys(raw)) {
        errors.add('[$locale] Duplicate key: $key');
      }

      final decoded = jsonDecode(raw) as Map<String, dynamic>;
      final localeMessages = <String, String>{};
      for (final entry in decoded.entries) {
        if (entry.key.startsWith('@')) continue;
        final value = entry.value;
        if (value is! String) {
          errors.add('[$locale] Non-string value for key: ${entry.key}');
          continue;
        }
        if (value.trim().isEmpty) {
          errors.add('[$locale] Empty value for key: ${entry.key}');
        }
        localeMessages[entry.key] = value;
      }
      messages[locale] = localeMessages;
    }

    final allKeys = <String>{
      for (final map in messages.values) ...map.keys,
    }.toList()
      ..sort();

    for (final key in allKeys) {
      final missingIn = <String>[
        for (final locale in _locales)
          if (!messages[locale]!.containsKey(key)) locale,
      ];
      if (missingIn.isNotEmpty) {
        errors.add('Missing key "$key" in: ${missingIn.join(', ')}');
        continue;
      }

      final parsedByLocale = {
        for (final locale in _locales)
          locale: _parseIcuMessage(messages[locale]![key]!),
      };

      final enPlaceholders = parsedByLocale['en']!.placeholders.toList()..sort();
      for (final locale in const ['fr', 'ar']) {
        final other = parsedByLocale[locale]!.placeholders.toList()..sort();
        if (enPlaceholders.join(',') != other.join(',')) {
          errors.add(
            'Placeholder mismatch for "$key": '
            'en={${enPlaceholders.join(', ')}} '
            '$locale={${other.join(', ')}}',
          );
        }
      }

      final allIcuKinds = <String>{
        for (final parsed in parsedByLocale.values) ...parsed.icuKinds,
      };
      for (final kind in allIcuKinds) {
        final missingKind = <String>[
          for (final locale in _locales)
            if (!parsedByLocale[locale]!.icuKinds.contains(kind)) locale,
        ];
        if (missingKind.isNotEmpty) {
          errors.add(
            'ICU $kind mismatch for "$key": missing in [${missingKind.join(', ')}]',
          );
        }
      }
    }

    expect(
      errors,
      isEmpty,
      reason: 'ARB differences found:\n${errors.map((e) => '  - $e').join('\n')}',
    );
  });
}
