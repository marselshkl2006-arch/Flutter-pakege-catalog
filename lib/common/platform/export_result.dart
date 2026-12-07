sealed class ExportResult {}

class ExportSaved extends ExportResult {
  final String path;
  ExportSaved(this.path);
}

class ExportNotSupported extends ExportResult {}

class ExportError extends ExportResult {
  final String message;
  ExportError(this.message);
}
