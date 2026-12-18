# Crates Catalog (Flutter)

Каталог пакетов Rust (crates.io) на Flutter.

## Таргеты
- Web (Chrome)
- Android (эмулятор/устройство)
- Linux (Desktop)

## Стек
- Сеть: Dio + DTO (`json_serializable`), ошибки через `LoadException`
- Состояние: `flutter_bloc` (Cubit), `Equatable`
- Навигация: `go_router` + `ShellRoute`
- Хранилище: `SharedPreferences` (тема, язык, кэш, избранное)
- Экспорт: условный импорт (`dart:io` / `package:web`)
- Локализация: ARB + `flutter gen-l10n`

## Запуск
### Web
```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter run -d chrome --web-port 8080
--web-port 8080 фиксирует origin: без него localStorage при каждом запуске пустой.

Android
bash
flutter run -d emulator-5554
В AndroidManifest.xml объявлено разрешение INTERNET.

Linux
bash
flutter run -d linux
Проверки
bash
flutter analyze
flutter test
python3 tools/check_strings.py
