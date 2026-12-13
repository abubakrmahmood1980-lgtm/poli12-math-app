import 'dart:convert';
import 'dart:io';

/// Pure-Dart zero-plugin offline JSON storage service that works identically
/// on Windows Desktop and Android without requiring native plugin symlinks.
class LocalStorageService {
  LocalStorageService({this.inMemoryOnly = false});

  final bool inMemoryOnly;
  Map<String, dynamic> _cache = {};
  File? _file;
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    _initialized = true;
    if (inMemoryOnly) return;
    try {
      final dir = _resolveStorageDirectory();
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      _file = File('${dir.path}${Platform.pathSeparator}poli12_math_state.json');
      if (await _file!.exists()) {
        final raw = await _file!.readAsString();
        if (raw.trim().isNotEmpty) {
          final decoded = jsonDecode(raw);
          if (decoded is Map<String, dynamic>) {
            _cache = decoded;
          }
        }
      }
    } catch (_) {
      // Fallback safely to in-memory storage if filesystem is restricted
      _file = null;
    }
  }

  Directory _resolveStorageDirectory() {
    if (Platform.isWindows) {
      final localAppData = Platform.environment['LOCALAPPDATA'];
      if (localAppData != null && localAppData.isNotEmpty) {
        return Directory('$localAppData\\Poli12MathScientific');
      }
      return Directory('${Directory.systemTemp.path}\\Poli12MathScientific');
    }
    if (Platform.isAndroid) {
      // Directory.systemTemp on Android points to /data/user/0/<pkg>/cache
      final parent = Directory.systemTemp.parent;
      return Directory('${parent.path}/files/poli12_math');
    }
    if (Platform.isIOS) {
      // Directory.systemTemp on iOS points to <AppContainer>/tmp
      final parent = Directory.systemTemp.parent;
      return Directory('${parent.path}/Documents/poli12_math');
    }
    return Directory('${Directory.systemTemp.path}/poli12_math');
  }

  Future<void> _persist() async {
    final f = _file;
    if (f == null) return;
    try {
      await f.writeAsString(jsonEncode(_cache), flush: true);
    } catch (_) {
      // Keep running smoothly even if disk write fails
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
