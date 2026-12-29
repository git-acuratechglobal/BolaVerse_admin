import 'package:flutter/foundation.dart';

class AdminSessionStorage {
  int? readLastActivityMs() => null;
  void writeLastActivityMs(int ms) {}
  void clearLastActivity() {}

  String? readActiveTab() => null;
  void writeActiveTab(String tab) {}
  void clearActiveTab() {}

  void clearAll() {}

  VoidCallback attachActivityListeners(VoidCallback onActivity) => () {};

  VoidCallback attachCrossTabListener({
    required ValueChanged<int> onRemoteActivity,
    required VoidCallback onRemoteLogout,
  }) =>
      () {};
}
