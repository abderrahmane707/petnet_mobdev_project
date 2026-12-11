import 'package:flutter/widgets.dart';

enum SettingsStatus { loading, done, error }

class SettingsState {
  final SettingsStatus status;
  final String language;
  final bool push;
  final bool previews;
  final bool hasPlus;
  final String message;

  const SettingsState({
    required this.status,
    this.language = 'en',
    this.push = true,
    this.previews = true,
    this.hasPlus = false,
    this.message = '',
  });

  const SettingsState.loading() : this(status: SettingsStatus.loading);

  Locale get locale => Locale(language);

  SettingsState copyWith({
    String? language,
    bool? push,
    bool? previews,
    bool? hasPlus,
  }) {
    return SettingsState(
      status: status,
      language: language ?? this.language,
      push: push ?? this.push,
      previews: previews ?? this.previews,
      hasPlus: hasPlus ?? this.hasPlus,
      message: message,
    );
  }
}