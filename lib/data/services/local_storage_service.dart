import 'dart:convert';
import 'storage_backend_stub.dart' show StorageBackend;
import 'storage_backend_stub.dart'
    if (dart.library.io) 'storage_backend_io.dart'
    if (dart.library.js_interop) 'storage_backend_web.dart' as backend;

/// Pure-Dart zero-plugin offline JSON storage service that works identically
/// on Windows Desktop, Android, Smart TV, iOS/iPadOS, and Safari Web PWA.
class LocalStorageService {
  LocalStorageService({this.inMemoryOnly = false});

  final bool inMemoryOnly;
  Map<String, dynamic> _cache = {};
  StorageBackend? _storage;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    if (inMemoryOnly) return;
    try {
      _storage = backend.createStorageBackend();
      final raw = await _storage!.readRaw();
      if (raw != null && raw.trim().isNotEmpty) {
        final decoded = jsonDecode(raw);
        if (decoded is Map<String, dynamic>) {
          _cache = decoded;
        }
      }
    } catch (_) {
      _storage = null;
    }
  }

  Future<void> _persist() async {
    final s = _storage;
    if (s == null) return;
    try {
      await s.writeRaw(jsonEncode(_cache));
    } catch (_) {
      // Keep running smoothly even if storage write is unavailable
    }
  }

  List<String> getStringList(String key) {
    final v = _cache[key];
    if (v is List) {
      return v.map((e) => e.toString()).toList();
    }
    return [];
  }

  Future<void> setStringList(String key, List<String> value) async {
    _cache[key] = value;
    await _persist();
  }

  Map<String, int> getIntMap(String key) {
    final v = _cache[key];
    if (v is Map) {
      return v.map((k, val) => MapEntry(k.toString(), (val as num).toInt()));
    }
    return {};
  }

  Future<void> setIntMap(String key, Map<String, int> map) async {
    _cache[key] = map;
    await _persist();
  }

  List<Map<String, dynamic>> getJsonList(String key) {
    final v = _cache[key];
    if (v is List) {
      return v.whereType<Map<String, dynamic>>().toList();
    }
    return [];
  }

  Future<void> setJsonList(String key, List<Map<String, dynamic>> list) async {
    _cache[key] = list;
    await _persist();
  }

  bool getBool(String key, {bool defaultValue = false}) {
    final v = _cache[key];
    return v is bool ? v : defaultValue;
  }

  Future<void> setBool(String key, bool value) async {
    _cache[key] = value;
    await _persist();
  }

  double getDouble(String key, {double defaultValue = 1.0}) {
    final v = _cache[key];
    return v is num ? v.toDouble() : defaultValue;
  }

  Future<void> setDouble(String key, double value) async {
    _cache[key] = value;
    await _persist();
  }
}
