// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Каталог крейтов';

  @override
  String get searchHint => 'Поиск крейтов...';

  @override
  String get noResults => 'Ничего не найдено';

  @override
  String get detailsTitle => 'Детали крейта';

  @override
  String get theme => 'Тема';

  @override
  String get language => 'Язык';

  @override
  String get retry => 'Повторить';

  @override
  String get version => 'Версия';

  @override
  String get downloads => 'Загрузки';

  @override
  String get error_timeout => 'Превышено время ожидания';

  @override
  String get error_no_connection => 'Нет подключения к интернету';

  @override
  String get error_not_found => 'Запись не найдена';

  @override
  String get error_server => 'Ошибка сервера';

  @override
  String get error_unknown => 'Неизвестная ошибка';

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String get favoritesEmpty => 'Список избранного пуст';

  @override
  String get back => 'Назад';

  @override
  String get cachedBanner => 'Показаны сохранённые данные (нет сети)';

  @override
  String get selectCrate => 'Выберите крейт из списка слева';

  @override
  String get exportTooltip => 'Экспорт избранного';

  @override
  String get exportSaved => 'Сохранено';

  @override
  String get exportNotSupported => 'Экспорт не поддерживается';

  @override
  String get exportError => 'Ошибка экспорта';
}
