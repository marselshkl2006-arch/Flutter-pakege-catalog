import 'dart:js_interop';
import 'package:web/web.dart' as web;
import 'export_result.dart';

Future<ExportResult> exportFavorites(List<String> names) async {
  try {
    final content = names.join('\n');
    final blob =
        web.Blob([content.toJS].toJS, web.BlobPropertyBag(type: 'text/plain'));
    final url = web.URL.createObjectURL(blob);
    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = 'favorites.txt';
    anchor.click();
    web.URL.revokeObjectURL(url);
    return ExportSaved('Загрузки браузера');
  } catch (e) {
    return ExportError(e.toString());
  }
}
