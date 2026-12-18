import 'dart:io';
import 'package:path_provider/path_provider.dart';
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
    final dir = await getApplicationDocumentsDirectory();
    final file = File('${dir.path}/favorites.csv');
    final buffer = StringBuffer('name,version,description,downloads\n');
    for (final c in crates) {
      buffer.writeln(
        '${_csvEscape(c.id)},${_csvEscape(c.version)},'
        '${_csvEscape(c.description)},${c.downloads}',
      );
    }
    await file.writeAsString(buffer.toString());
    return ExportSaved(file.path);
  } catch (e) {
    return ExportError(e.toString());
  }
}
