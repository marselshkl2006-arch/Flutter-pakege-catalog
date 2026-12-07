# Flutter Crates Catalog

Кроссплатформенное приложение «Каталог крейтов» на Flutter.

## Реализовано
- **Домен:** Каталог пакетов Rust (crates.io).
- **State Manager:** Cubit (flutter_bloc).
- **Навигация:** GoRouter с типизированными маршрутами.
- **Архитектура:** Слоистая (features/crates/{data, domain, presentation}).
- **DI:** Provider для внедрения репозитория.

## Запуск
```bash
flutter run -d chrome --web-port 8080
flutter run -d linux
