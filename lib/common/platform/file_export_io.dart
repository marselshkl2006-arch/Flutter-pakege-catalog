import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'export_result.dart';

Future<ExportResult> exportFavorites(List<String> names) async {
  try {
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/favorites.txt');
    await file.writeAsString(names.join('\n'));
    return ExportSaved(file.path);
  } catch (e) {
    return ExportError(e.toString());
  }
}
