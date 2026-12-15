import 'dart:js_interop';
import 'storage_backend_stub.dart';

@JS('window.localStorage.getItem')
external JSString? _lsGetItem(JSString key);

@JS('window.localStorage.setItem')
external void _lsSetItem(JSString key, JSString value);

StorageBackend createStorageBackend() => _WebStorageBackend();

class _WebStorageBackend implements StorageBackend {
  static const _storageKey = 'poli12_math_state_v1';

  @override
  Future<String?> readRaw() async {
    try {
      return _lsGetItem(_storageKey.toJS)?.toDart;
    } catch (_) {
      return null;
    }
  }

  @override
  Future<void> writeRaw(String jsonText) async {
    try {
      _lsSetItem(_storageKey.toJS, jsonText.toJS);
    } catch (_) {}
  }
}
