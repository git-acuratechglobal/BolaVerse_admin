import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Placeholder admin auth. This checks a hardcoded credential and holds a
/// simple in-memory flag — good enough for a static-design pass.
///
/// TODO: replace with a real check once the backend exists — e.g. a Firebase
/// custom claim (`isAdmin: true`) verified server-side, with this provider
/// just reflecting FirebaseAuth state instead of holding its own bool.
class AdminAuthState {
  final bool isLoggedIn;
  final String? adminEmail;
  final String? error;

  const AdminAuthState({this.isLoggedIn = false, this.adminEmail, this.error});

  AdminAuthState copyWith({bool? isLoggedIn, String? adminEmail, String? error}) {
    return AdminAuthState(
      isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      adminEmail: adminEmail ?? this.adminEmail,
      error: error,
    );
  }
}

class AdminAuthNotifier extends Notifier<AdminAuthState> {
  static const _validEmail = 'Admin@yomail.com';
  static const _validPassword = 'Admin@123';

  @override
  AdminAuthState build() => const AdminAuthState();

  /// Static password: sample data only. The Firebase password of the same
  /// email also signs in to Firebase, which unlocks real data.
  Future<bool> login(String email, String password) async {
    final mail = email.trim().toLowerCase();
    final isStatic = mail == _validEmail.toLowerCase();
    // Firebase accounts allowed into the panel (testing).
    final isAdmin = isStatic || mail == 'walden.s@yopmail.com';
    var signedIn = false;
    if (isAdmin) {
      try {
        await FirebaseAuth.instance.signInWithEmailAndPassword(email: email.trim(), password: password);
        signedIn = true;
      } on FirebaseAuthException catch (e) {
        debugPrint('Firebase login failed: ${e.code} ${e.message}');
        signedIn = false;
      }
    }
    final ok = signedIn || (isStatic && password == _validPassword);
    if (ok) {
      state = AdminAuthState(isLoggedIn: true, adminEmail: email.trim());
      return true;
    }
    state = state.copyWith(isLoggedIn: false, error: 'Invalid email or password');
    return false;
  }

  void logout() {
    FirebaseAuth.instance.signOut();
    state = const AdminAuthState();
  }
}

final adminAuthProvider = NotifierProvider<AdminAuthNotifier, AdminAuthState>(AdminAuthNotifier.new);
