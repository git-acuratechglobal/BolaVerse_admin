import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bola_verse/features/admin/providers/session_storage.dart';

/// Inactivity timeout before auto-logout.
/// For quick testing, change this single line to `Duration(minutes: 2)`.
const Duration kSessionInactivityTimeout = Duration(hours: 24);

/// Minimum interval between writing the activity timestamp to localStorage.
const Duration _activitySaveThrottle = Duration(minutes: 1);

/// How often we check whether the inactivity timeout has elapsed.
const Duration _inactivityCheckInterval = Duration(seconds: 30);

class AdminAuthState {
  final bool isLoggedIn;
  final bool isRestoring;
  final String? adminEmail;
  final String? error;

  const AdminAuthState({
    this.isLoggedIn = false,
    this.isRestoring = true,
    this.adminEmail,
    this.error,
  });

  AdminAuthState copyWith({
    bool? isLoggedIn,
    bool? isRestoring,
    String? adminEmail,
    String? error,
  }) {
    return AdminAuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      isRestoring: isRestoring ?? this.isRestoring,
      adminEmail: adminEmail ?? this.adminEmail,
      error: error,
    );
  }
}

class AdminAuthNotifier extends Notifier<AdminAuthState> {
  static const _allowedEmails = {
    'admin@yomail.com',
    'walden.s@yopmail.com',
  };

  final AdminSessionStorage _storage = AdminSessionStorage();
  Timer? _inactivityTimer;
  VoidCallback? _detachActivity;
  VoidCallback? _detachCrossTab;
  int _lastKnownActivityMs = 0;
  int _lastSavedActivityMs = 0;

  @override
  AdminAuthState build() {
    ref.onDispose(_stopWatchers);
    Future.microtask(_restoreSession);
    return const AdminAuthState(isLoggedIn: false, isRestoring: true);
  }

  bool _isAllowedEmail(String? email) {
    if (email == null) return false;
    return _allowedEmails.contains(email.trim().toLowerCase());
  }

  bool _isExpired(int lastActivityMs) {
    final elapsedMs = DateTime.now().millisecondsSinceEpoch - lastActivityMs;
    return elapsedMs >= kSessionInactivityTimeout.inMilliseconds;
  }

  Future<void> _restoreSession() async {
    try {
      // Wait for Firebase Auth to restore its persisted web session (if any).
      User? firebaseUser = FirebaseAuth.instance.currentUser;
      if (firebaseUser == null) {
        try {
          firebaseUser = await FirebaseAuth.instance
              .authStateChanges()
              .first
              .timeout(const Duration(seconds: 5));
        } catch (_) {
          firebaseUser = FirebaseAuth.instance.currentUser;
        }
      }

      if (firebaseUser == null || !_isAllowedEmail(firebaseUser.email)) {
        await _forceLogout();
        return;
      }

      final savedMs = _storage.readLastActivityMs();
      if (savedMs == null || _isExpired(savedMs)) {
        await _forceLogout();
        return;
      }

      _lastKnownActivityMs = savedMs;
      _lastSavedActivityMs = savedMs;
      _startWatchers();
      state = AdminAuthState(
        isLoggedIn: true,
        isRestoring: false,
        adminEmail: firebaseUser.email!.trim(),
      );
    } catch (e) {
      debugPrint('Admin session restore failed: $e');
      state = const AdminAuthState(isLoggedIn: false, isRestoring: false);
    }
  }

  /// Firebase Auth only — no static fallback login or hardcoded password.
  Future<bool> login(String email, String password) async {
    final trimmedEmail = email.trim();
    if (!_isAllowedEmail(trimmedEmail)) {
      state = const AdminAuthState(
        isLoggedIn: false,
        isRestoring: false,
        error: 'Invalid email or password',
      );
      return false;
    }

    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: trimmedEmail,
        password: password,
      );
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      _storage.writeLastActivityMs(nowMs);
      _lastKnownActivityMs = nowMs;
      _lastSavedActivityMs = nowMs;
      _startWatchers();
      state = AdminAuthState(
        isLoggedIn: true,
        isRestoring: false,
        adminEmail: trimmedEmail,
      );
      return true;
    } on FirebaseAuthException catch (e) {
      debugPrint('Firebase login failed: ${e.code} ${e.message}');
      state = const AdminAuthState(
        isLoggedIn: false,
        isRestoring: false,
        error: 'Invalid email or password',
      );
      return false;
    }
  }

  void logout() {
    _forceLogout();
  }

  Future<void> _forceLogout() async {
    _stopWatchers();
    _storage.clearAll();
    _lastKnownActivityMs = 0;
    _lastSavedActivityMs = 0;
    try {
      if (FirebaseAuth.instance.currentUser != null) {
        await FirebaseAuth.instance.signOut();
      }
    } catch (_) {}
    state = const AdminAuthState(isLoggedIn: false, isRestoring: false);
  }

  void _recordActivity() {
    if (!state.isLoggedIn) return;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    _lastKnownActivityMs = nowMs;
    if (nowMs - _lastSavedActivityMs >= _activitySaveThrottle.inMilliseconds) {
      _lastSavedActivityMs = nowMs;
      _storage.writeLastActivityMs(nowMs);
    }
  }

  void _startWatchers() {
    _stopWatchers();
    _detachActivity = _storage.attachActivityListeners(_recordActivity);
    _detachCrossTab = _storage.attachCrossTabListener(
      onRemoteActivity: (ms) {
        if (ms > _lastKnownActivityMs) _lastKnownActivityMs = ms;
        if (ms > _lastSavedActivityMs) _lastSavedActivityMs = ms;
      },
      onRemoteLogout: () {
        if (!state.isLoggedIn) return;
        _stopWatchers();
        _lastKnownActivityMs = 0;
        _lastSavedActivityMs = 0;
        FirebaseAuth.instance.signOut();
        state = const AdminAuthState(isLoggedIn: false, isRestoring: false);
      },
    );
    _inactivityTimer = Timer.periodic(_inactivityCheckInterval, (_) {
      if (!state.isLoggedIn) return;
      final storedMs = _storage.readLastActivityMs() ?? 0;
      final latestMs =
          storedMs > _lastKnownActivityMs ? storedMs : _lastKnownActivityMs;
      if (latestMs == 0 || _isExpired(latestMs)) {
        _forceLogout();
      }
    });
  }

  void _stopWatchers() {
    _inactivityTimer?.cancel();
    _inactivityTimer = null;
    _detachActivity?.call();
    _detachActivity = null;
    _detachCrossTab?.call();
    _detachCrossTab = null;
  }
}

final adminAuthProvider =
    NotifierProvider<AdminAuthNotifier, AdminAuthState>(AdminAuthNotifier.new);
