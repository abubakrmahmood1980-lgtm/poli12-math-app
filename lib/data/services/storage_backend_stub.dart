abstract class StorageBackend {
  Future<String?> readRaw();
  Future<void> writeRaw(String jsonText);
}

StorageBackend createStorageBackend() => _StubStorageBackend();

class _StubStorageBackend implements StorageBackend {
  @override
  Future<String?> readRaw() async => null;

  @override
  Future<void> writeRaw(String jsonText) async {}
}
