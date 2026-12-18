import 'dart:js_interop';
import 'package:web/web.dart' as web;
import '../../features/crates/domain/models/crate.dart';
import 'export_result.dart';

String _csvEscape(String s) {
  if (s.contains(',') || s.contains('"') || s.contains('\n')) {
    return '"${s.replaceAll('"', '""')}"';
  }
  return s;
}

Future<ExportResult> exportFavorites(List<Crate> crates) async {
  try {
    final buffer = StringBuffer('name,version,description,downloads\n');
    for (final c in crates) {
      buffer.writeln(
        '${_csvEscape(c.id)},${_csvEscape(c.version)},'
        '${_csvEscape(c.description)},${c.downloads}',
      );
    }
    final content = buffer.toString();
    final blob = web.Blob(
      [content.toJS].toJS,
      web.BlobPropertyBag(type: 'text/csv'),
    );
    final url = web.URL.createObjectURL(blob);
    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = 'favorites.csv';
    anchor.click();
    web.URL.revokeObjectURL(url);
    return ExportSaved('Загрузки браузера');
  } catch (e) {
    return ExportError(e.toString());
  }
}
