import 'dart:async';

import 'package:flutter/foundation.dart';

/// Base class for a single-collection Firestore -> SQLite sync listener.
///
/// Subclasses (AnimalsSync, SavedSync, MessagesSync, DirectorySync,
/// RequestsSync, NotificationsSync, ProfileSync, SubscriptionSync) attach
/// Firestore snapshot listeners in [start], write updates to SQLite, and call
/// [notifyChanged] so interested Cubits can reload.
abstract class SyncListener {
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  final StreamController<void> _changes = StreamController<void>.broadcast();

  /// Short identifier used in debug logs (for example: 'animals', 'saved').
  String get name;

  /// Broadcast stream that emits after this listener writes new data to SQLite.
  Stream<void> get changes => _changes.stream;

  /// Attaches Firestore listeners for [uid]. Should return once listeners are
  /// attached without waiting for the first snapshot.
  Future<void> start(String uid);

  /// Detaches all listeners. Defaults to cancelling tracked subscriptions.
  Future<void> stop() async {
    await cancelAll();
  }

  /// Clears any local cache or in-memory state owned by this listener.
  Future<void> clearLocal();

  /// Tracks [subscription] so [cancelAll] / default [stop] cancels it.
  @protected
  void track(StreamSubscription<dynamic> subscription) {
    _subscriptions.add(subscription);
  }

  /// Cancels and forgets all tracked subscriptions.
  @protected
  Future<void> cancelAll() async {
    final pending = List<StreamSubscription<dynamic>>.of(_subscriptions);
    _subscriptions.clear();
    for (final sub in pending) {
      try {
        await sub.cancel();
      } catch (e) {
        log('error cancelling subscription: $e');
      }
    }
  }

  /// Logs a sync message prefixed with `[sync] <name>:`.
  @protected
  void log(String message) {
    debugPrint('[sync] $name: $message');
  }

  /// Notifies listeners of [changes] that local SQLite data was updated.
  @protected
  void notifyChanged() {
    if (!_changes.isClosed) {
      _changes.add(null);
    }
  }
}
