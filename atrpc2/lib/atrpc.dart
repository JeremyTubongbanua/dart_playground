import 'dart:io';

abstract class LoggingLibrary {
  Future<bool> logInfo(String message);
  Future<bool> logSevere(String message);
  Future<bool> logShout(String message);
  Future<List<String>> getLogs();
}

class LoggingLibraryTextFile extends LoggingLibrary {
  String _filePath;
  static final Map<String, LoggingLibraryTextFile> _instances = {};

  factory LoggingLibraryTextFile(final String filePath) {
    if (_instances.containsKey(filePath)) {
      return _instances[filePath]!;
    }
    final instance = LoggingLibraryTextFile._internal(filePath);
    _instances[filePath] = instance;
    return instance;
  }

  LoggingLibraryTextFile._internal(this._filePath);

  @override
  Future<bool> logInfo(String message) async {
    File file = File(_filePath);
    await file.writeAsString('INFO: $message\n', mode: FileMode.append);
    return Future.value(true);
  }

  @override
  Future<bool> logSevere(String message) async {
    File file = File(_filePath);
    await file.writeAsString('SEVERE: $message\n', mode: FileMode.append);
    return Future.value(true);
  }

  @override
  Future<bool> logShout(String message) async {
    File file = File(_filePath);
    await file.writeAsString('SHOUT: $message\n', mode: FileMode.append);
    return Future.value(true);
  }

  @override
  Future<List<String>> getLogs() async {
    File file = File(_filePath);
    if (await file.exists()) {
      return file.readAsLines();
    } else {
      return Future.value([]);
    }
  }
}
