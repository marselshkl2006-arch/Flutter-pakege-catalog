// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Crates Catalog';

  @override
  String get searchHint => 'Search crates...';

  @override
  String get noResults => 'Nothing found';

  @override
  String get detailsTitle => 'Crate Details';

  @override
  String get theme => 'Theme';

  @override
  String get language => 'Language';

  @override
  String get retry => 'Retry';

  @override
  String get error_timeout => 'Request timed out';

  @override
  String get error_no_connection => 'No internet connection';

  @override
  String get error_not_found => 'Record not found';

  @override
  String get error_server => 'Server error';

  @override
  String get error_unknown => 'Unknown error';

  @override
  String get version => 'Version';

  @override
  String get downloads => 'Downloads';
}
