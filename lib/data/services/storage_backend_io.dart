import 'dart:io';
import 'storage_backend_stub.dart';

StorageBackend createStorageBackend() => _IoStorageBackend();

class _IoStorageBackend implements StorageBackend {
  File? _file;

  Directory _resolveStorageDirectory() {
    if (Platform.isWindows) {
      final localAppData = Platform.environment['LOCALAPPDATA'];
      if (localAppData != null && localAppData.isNotEmpty) {
        return Directory('$localAppData\\Poli12MathScientific');
      }
      return Directory('${Directory.systemTemp.path}\\Poli12MathScientific');
    }
    if (Platform.isAndroid) {
      final parent = Directory.systemTemp.parent;
      return Directory('${parent.path}/files/poli12_math');
    }
    if (Platform.isIOS) {
      final parent = Directory.systemTemp.parent;
      return Directory('${parent.path}/Documents/poli12_math');
    }
    return Directory('${Directory.systemTemp.path}/poli12_math');
  }

  Future<File?> _ensureFile() async {
    if (_file != null) return _file;
    try {
      final dir = _resolveStorageDirectory();
      if (!await dir.exists()) {
        await dir.create(recursive: true);
      }
      _file = File('${dir.path}${Platform.pathSeparator}poli12_math_state.json');
      return _file;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<String?> readRaw() async {
    try {
      final f = await _ensureFile();
      if (f != null && await f.exists()) {
        return await f.readAsString();
      }
    } catch (_) {}
    return null;
  }

  @override
  Future<void> writeRaw(String jsonText) async {
    try {
      final f = await _ensureFile();
      if (f != null) {
        await f.writeAsString(jsonText, flush: true);
      }
    } catch (_) {}
  }
}
