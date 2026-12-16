import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Persists notice read/unread overrides across app restarts.
class NoticeLocalStorage {
  NoticeLocalStorage(this._prefs);

  static const _storageKey = 'notice_read_state_v1';

  final SharedPreferences _prefs;

  /// Loads persisted `{noticeId: isRead}` overrides from local storage.
  Map<String, bool> loadReadOverrides() {
    final raw = _prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) {
      return <String, bool>{};
    }
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) {
        return <String, bool>{};
      }
      final result = <String, bool>{};
      for (final entry in decoded.entries) {
        if (entry.value is bool) {
          result[entry.key] = entry.value as bool;
        }
      }
      return result;
    } on FormatException {
      return <String, bool>{};
    }
  }

  /// Persists a single notice's read flag.
  Future<void> saveReadOverride(String id, bool isRead) async {
    final current = loadReadOverrides();
    current[id] = isRead;
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  /// Persists multiple notice read flags atomically in one write.
  Future<void> saveAllReadOverrides(Map<String, bool> overrides) async {
    final current = loadReadOverrides()..addAll(overrides);
    await _prefs.setString(_storageKey, jsonEncode(current));
  }

  /// Clears all persisted read-state overrides.
  Future<void> clearOverrides() async {
    await _prefs.remove(_storageKey);
  }
}
