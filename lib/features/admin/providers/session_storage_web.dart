import 'dart:js_interop';
import 'package:flutter/foundation.dart';
// ignore: depend_on_referenced_packages
import 'package:web/web.dart' as web;

/// Browser storage helper for non-sensitive session metadata only.
/// NEVER stores passwords or auth tokens — Firebase Auth manages its own web persistence.
class AdminSessionStorage {
  static const String _lastActivityKey = 'bv_admin_last_activity_ms';
  static const String _activeTabKey = 'bv_admin_active_tab';

  int? readLastActivityMs() {
    try {
      final raw = web.window.localStorage.getItem(_lastActivityKey);
      return raw == null ? null : int.tryParse(raw);
    } catch (_) {
      return null;
    }
  }

  void writeLastActivityMs(int ms) {
    try {
      web.window.localStorage.setItem(_lastActivityKey, ms.toString());
    } catch (_) {}
  }

  void clearLastActivity() {
    try {
      web.window.localStorage.removeItem(_lastActivityKey);
    } catch (_) {}
  }

  String? readActiveTab() {
    try {
      final raw = web.window.localStorage.getItem(_activeTabKey);
      return (raw == null || raw.isEmpty) ? null : raw;
    } catch (_) {
      return null;
    }
  }

  void writeActiveTab(String tab) {
    try {
      web.window.localStorage.setItem(_activeTabKey, tab);
    } catch (_) {}
  }

  void clearActiveTab() {
    try {
      web.window.localStorage.removeItem(_activeTabKey);
    } catch (_) {}
  }

  void clearAll() {
    clearLastActivity();
    clearActiveTab();
  }

  /// Listens for user interactions across the browser window.
  VoidCallback attachActivityListeners(VoidCallback onActivity) {
    const events = [
      'pointerdown',
      'pointermove',
      'keydown',
      'wheel',
      'scroll',
      'touchstart',
    ];
    final listener = ((web.Event _) => onActivity()).toJS;
    for (final event in events) {
      web.window.addEventListener(event, listener, true.toJS);
    }
    return () {
      for (final event in events) {
        web.window.removeEventListener(event, listener, true.toJS);
      }
    };
  }

  /// Syncs activity timestamps and logout across all open tabs on the same origin.
  VoidCallback attachCrossTabListener({
    required ValueChanged<int> onRemoteActivity,
    required VoidCallback onRemoteLogout,
  }) {
    final listener = ((web.Event event) {
      final storageEvent = event as web.StorageEvent;
      final key = storageEvent.key;
      final newValue = storageEvent.newValue;
      if (key == _lastActivityKey) {
        if (newValue == null) {
          onRemoteLogout();
        } else {
          final ms = int.tryParse(newValue);
          if (ms != null) onRemoteActivity(ms);
        }
      } else if (key == null) {
        // localStorage.clear() was called in another tab
        onRemoteLogout();
      }
    }).toJS;
    web.window.addEventListener('storage', listener);
    return () => web.window.removeEventListener('storage', listener);
  }
}
