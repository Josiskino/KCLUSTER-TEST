import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

final class CacheEntry {
  const CacheEntry({required this.data, required this.savedAt});

  final Object? data;
  final DateTime savedAt;

  bool isFresh(Duration ttl, DateTime now) => now.difference(savedAt) < ttl;
}

abstract interface class CacheStore {
  Future<CacheEntry?> read(String key);
  Future<void> write(String key, Object? data);
  Future<void> removeWhere(String prefix);
  Future<void> purgeExpired();
}

final class SharedPreferencesCacheStore implements CacheStore {
  SharedPreferencesCacheStore(
    this._preferences, {
    this.maxAge = const Duration(hours: 24),
    this._now = DateTime.now,
  });

  static const _prefix = 'api_cache.';
  final SharedPreferences _preferences;
  final Duration maxAge;
  final DateTime Function() _now;

  @override
  Future<CacheEntry?> read(String key) async {
    final storageKey = '$_prefix$key';
    final raw = _preferences.get(storageKey);
    if (raw == null) return null;

    final entry = _decode(raw);
    if (entry != null && entry.isFresh(maxAge, _now())) return entry;

    await _preferences.remove(storageKey);
    return null;
  }

  @override
  Future<void> write(String key, Object? data) async {
    final stored = await _preferences.setString(
      '$_prefix$key',
      jsonEncode({'savedAt': _now().toUtc().toIso8601String(), 'data': data}),
    );
    if (!stored) throw const FormatException('Unable to persist cache entry.');
  }

  @override
  Future<void> removeWhere(String prefix) async {
    await Future.wait(
      _preferences
          .getKeys()
          .where((key) => key.startsWith('$_prefix$prefix'))
          .map(_preferences.remove),
    );
  }

  @override
  Future<void> purgeExpired() async {
    await Future.wait(
      _preferences
          .getKeys()
          .where((key) => key.startsWith(_prefix))
          .map((key) => read(key.substring(_prefix.length))),
    );
  }

  CacheEntry? _decode(Object raw) {
    if (raw is! String) return null;
    try {
      final decoded = jsonDecode(raw);
      if (decoded case {
        'savedAt': final String timestamp,
        'data': final data,
      }) {
        final savedAt = DateTime.tryParse(timestamp);
        if (savedAt != null) return CacheEntry(data: data, savedAt: savedAt);
      }
    } on FormatException {
      return null;
    }
    return null;
  }
}
