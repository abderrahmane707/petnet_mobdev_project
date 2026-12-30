import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// Lightweight zero-dependency connectivity monitor using DNS lookup.
///
/// Re-checks periodically and whenever the app resumes to the foreground.
/// Because it uses `dart:io` instead of adding `connectivity_plus`, it does
/// not modify `pubspec.yaml` and accurately catches Airplane mode / no-route
/// offline states without blocking cached SQLite reads.
class ConnectivityService with WidgetsBindingObserver {
  ConnectivityService._();

  static final ConnectivityService instance = ConnectivityService._();

  static const Duration _pollInterval = Duration(seconds: 8);
  static const Duration _lookupTimeout = Duration(seconds: 3);
  static const List<String> _probeHosts = [
    'firestore.googleapis.com',
    'google.com',
  ];

  final ValueNotifier<bool> isOnline = ValueNotifier<bool>(true);

  Timer? _timer;
  bool _started = false;
  bool _checking = false;

  void start() {
    if (_started) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    unawaited(checkNow());
    _timer = Timer.periodic(_pollInterval, (_) => unawaited(checkNow()));
  }

  void stop() {
    if (!_started) return;
    _started = false;
    WidgetsBinding.instance.removeObserver(this);
    _timer?.cancel();
    _timer = null;
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(checkNow());
    }
  }

  Future<bool> checkNow() async {
    if (_checking) return isOnline.value;
    _checking = true;
    try {
      var online = false;
      for (final host in _probeHosts) {
        try {
          final result =
              await InternetAddress.lookup(host).timeout(_lookupTimeout);
          if (result.isNotEmpty && result.first.rawAddress.isNotEmpty) {
            online = true;
            break;
          }
        } catch (_) {
          // Try next probe host.
        }
      }
      if (isOnline.value != online) {
        isOnline.value = online;
      }
      return online;
    } finally {
      _checking = false;
    }
  }
}
