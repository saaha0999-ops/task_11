# Практическая работа №11. Управление зависимостями проекта во Flutter

Каждое задание решено отдельной программой: код лежит в своём файле, а файл помещён в папку этого задания. Ниже для каждого задания приведены его номер, название, путь к файлу и полный код.

## Как пользоваться

- Папки `topic_N/` содержат задания тем 1–5 (номера 1.1–5.5), папки `block_N/` содержат 50 смешанных заданий (по 10 в блоке). Имя папки задания состоит из его номера и краткого названия.
- В папке обычно один файл. Несколько файлов лежат вместе только там, где решение по смыслу состоит из нескольких частей (`pubspec.yaml` и код, Android и iOS, пакет и приложение).
- Консольные Dart-программы запускаются командой `dart run <файл>.dart` из корня Flutter-проекта; программы, которые вызывают `flutter` или `dart pub`, работают с `pubspec.yaml` проекта, в котором запущены.
- Файлы YAML, Gradle, XML и Info.plist копируются на своё место в проекте Flutter (пути указаны в заголовках файлов).
- Программы с кодогенерацией (`freezed`, `drift`, `retrofit`, `injectable`, `auto_route`) требуют после копирования выполнить `dart run build_runner build --delete-conflicting-outputs`: файлы `*.g.dart`, `*.freezed.dart`, `*.gr.dart` создаются генератором.
- Код без комментариев и без пустых строк.

## Содержание

- Тема 1. Категории зависимостей и семантическое версионирование (SemVer)
  - Задание 1.1. Расшифровка диапазонов версий
  - Задание 1.2. Перенос генераторов: build_runner только в dev_dependencies
  - Задание 1.3. Фиксация точной версии path_provider
  - Задание 1.4. Конфликт транзитивных библиотек crypto: блок dependency_overrides
  - Задание 1.5. Антипаттерн версии any
- Тема 2. Источники пакетов: pub.dev, Git, локальные пути и приватные реестры
  - Задание 2.1. Подключение ветки feature из Git
  - Задание 2.2. Фиксация по хэшу коммита
  - Задание 2.3. Локальный модуль-пакет packages/my_math
  - Задание 2.4. Переопределение публичного пакета на локальный форк
  - Задание 2.5. Декларация hosted-пакета с JFrog Artifactory
- Тема 3. Алгоритм разрешения конфликтов и роль pubspec.lock
  - Задание 3.1. Анализ дерева через pub deps: глубина самого длинного пути
  - Задание 3.2. Эксперимент с обновлением shared_preferences
  - Задание 3.3. Аудит устаревших пакетов: pub outdated
  - Задание 3.4. Удаление кэша зависимостей и восстановление проекта
  - Задание 3.5. Проверка целостности хэша пакета flutter_lints
- Тема 4. Кодогенерация и dev-инструментарий: связка build_runner
  - Задание 4.1. Настройка связки json_serializable и генерация user.g.dart
  - Задание 4.2. Конфигурация build.yaml: поля в snake_case
  - Задание 4.3. Очистка сгенерированного кода
  - Задание 4.4. Исключение кэшей сборщика из Git
  - Задание 4.5. Замер времени генерации и роль директивы part
- Тема 5. Нативные плагины и связка с платформами (Gradle / CocoaPods)
  - Задание 5.1. Плагин геолокации: изменения в Gradle после pub get
  - Задание 5.2. Подъём minSdkVersion для local_auth
  - Задание 5.3. Диагностика CocoaPods: pod outdated
  - Задание 5.4. Плагин camera: разрешения в манифесте Android и Info.plist
  - Задание 5.5. Сборка Web при наличии плагина без поддержки Web
- Блок 1 (задания 1–10). Версионирование, SemVer и разрешение конфликтов
  - Блок 1. Задание 1. Разрешение тупика зависимостей intl: dependency_overrides и риски
  - Блок 1. Задание 2. Пре-релиз flutter_bloc 9.0.0-alpha.1
  - Блок 1. Задание 3. Аудит безопасности зависимостей
  - Блок 1. Задание 4. Откат версии dio на один минорный релиз
  - Блок 1. Задание 5. Блокировка изменений pubspec.lock в CI
  - Блок 1. Задание 6. Выявление дублирующихся библиотек
  - Блок 1. Задание 7. Поиск не-Null-Safe библиотек
  - Блок 1. Задание 8. Ограничение платформенной совместимости секцией platforms
  - Блок 1. Задание 9. Контроль размера бандла: --analyze-size
  - Блок 1. Задание 10. Миграция на shared_preferences: адаптер совместимости
- Блок 2 (задания 11–20). Мультимодульные монорепозитории и Git-пакеты
  - Блок 2. Задание 11. Проектирование монорепозитория: app и три локальных пакета
  - Блок 2. Задание 12. Сквозные относительные пути: ui_kit зависит от core_utils
  - Блок 2. Задание 13. Git-пакет GitLab с авторизацией по SSH-ключу
  - Блок 2. Задание 14. Интеграция Melos для монорепозитория
  - Блок 2. Задание 15. Сухая публикация пакета (dry run)
  - Блок 2. Задание 16. Исключение служебных файлов пакета: .pubignore
  - Блок 2. Задание 17. README и CHANGELOG для Pub Points
  - Блок 2. Задание 18. Сквозное версионирование монорепозитория: единый скрипт обновления версий
  - Блок 2. Задание 19. Тестирование локального плагина через папку example/
  - Блок 2. Задание 20. Конфликт транзитивного Git-пакета: разные ветки одного репозитория
- Блок 3 (задания 21–30). Кодогенерация, build_runner и метапрограммирование
  - Блок 3. Задание 21. Генерация неизменяемых сущностей Freezed
  - Блок 3. Задание 22. Автоматический генератор роутинга auto_route
  - Блок 3. Задание 23. Генератор ассетов FlutterGen
  - Блок 3. Задание 24. Оптимизация скорости build_runner: generate_for
  - Блок 3. Задание 25. Генерация REST-клиента через Retrofit
  - Блок 3. Задание 26. Внедрение зависимостей через Injectable
  - Блок 3. Задание 27. Генерация базы данных Drift
  - Блок 3. Задание 28. Замер скорости build_runner
  - Блок 3. Задание 29. Разрешение конфликта файла *.g.dart при слиянии веток
  - Блок 3. Задание 30. CI-проверка актуальности кодогенерации
- Блок 4 (задания 31–40). Нативные плагины, CocoaPods и Gradle-конфликты
  - Блок 4. Задание 31. Ошибка checkDebugAarMetadata: версия compileSdk
  - Блок 4. Задание 32. Конфликт дубликатов Dex-файлов: multiDexEnabled
  - Блок 4. Задание 33. Сброс кэша CocoaPods на Apple Silicon
  - Блок 4. Задание 34. Интеграция Google Maps: ключи API для Android и iOS
  - Блок 4. Задание 35. Смена версии Kotlin в android/build.gradle
  - Блок 4. Задание 36. Статические фреймворки в Podfile
  - Блок 4. Задание 37. Фоновые разрешения геолокации: UIBackgroundModes
  - Блок 4. Задание 38. Условный вызов плагина по платформе
  - Блок 4. Задание 39. Push-уведомления Firebase
  - Блок 4. Задание 40. Переход на декларативный Plugins DSL в settings.gradle
- Блок 5 (задания 41–50). Безопасность, лицензирование, аудит и CI/CD
  - Блок 5. Задание 41. Экран лицензий и регистрация лицензии шрифта в LicenseRegistry
  - Блок 5. Задание 42. Аудит открытых лицензий: извлечение текстов в JSON
  - Блок 5. Задание 43. Блокировка копилефтных лицензий GPL/AGPL
  - Блок 5. Задание 44. Кэширование pub-cache в GitHub Actions
  - Блок 5. Задание 45. Аутентификация в приватном репозитории через PUB_TOKEN
  - Блок 5. Задание 46. Защита от подмены пакетов (typosquatting)
  - Блок 5. Задание 47. Анализ зависимостей без интернета (offline mode)
  - Блок 5. Задание 48. Проверка готовности графа зависимостей к новой версии SDK
  - Блок 5. Задание 49. Конфигурация Dependabot для еженедельного сканирования
  - Блок 5. Задание 50. Комплексный стресс-тест графа зависимостей

## Тема 1. Категории зависимостей и семантическое версионирование (SemVer)

### Задание 1.1. Расшифровка диапазонов версий

Файл `topic_1/1_1_version_ranges/version_ranges.dart`:

```dart
class Version implements Comparable<Version> {
const Version(this.major, this.minor, this.patch, [this.pre]);
final int major;
final int minor;
final int patch;
final String? pre;
factory Version.parse(String text) {
final trimmed = text.trim();
final dash = trimmed.indexOf('-');
final core = dash == -1 ? trimmed : trimmed.substring(0, dash);
final pre = dash == -1 ? null : trimmed.substring(dash + 1);
final parts = core.split('.');
if (parts.length != 3) {
throw FormatException('Некорректная версия: $text');
}
return Version(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]), pre);
}
@override
int compareTo(Version other) {
if (major != other.major) return major.compareTo(other.major);
if (minor != other.minor) return minor.compareTo(other.minor);
if (patch != other.patch) return patch.compareTo(other.patch);
final a = pre;
final b = other.pre;
if (a == b) return 0;
if (a == null) return 1;
if (b == null) return -1;
return a.compareTo(b);
}
@override
bool operator ==(Object other) => other is Version && compareTo(other) == 0;
@override
int get hashCode => Object.hash(major, minor, patch, pre);
@override
String toString() => '$major.$minor.$patch${pre == null ? '' : '-$pre'}';
}
class VersionRange {
const VersionRange(this.min, this.max, {this.minInclusive = true, this.maxInclusive = false});
final Version? min;
final Version? max;
final bool minInclusive;
final bool maxInclusive;
factory VersionRange.caret(String text) {
final base = Version.parse(text);
final Version upper;
if (base.major > 0) {
upper = Version(base.major + 1, 0, 0);
} else if (base.minor > 0) {
upper = Version(0, base.minor + 1, 0);
} else {
upper = Version(0, 0, base.patch + 1);
}
return VersionRange(base, upper);
}
factory VersionRange.parse(String text) {
final source = text.trim().replaceAll('"', '');
if (source == 'any') return const VersionRange(null, null);
if (source.startsWith('^')) return VersionRange.caret(source.substring(1));
Version? low;
Version? high;
var lowInclusive = true;
var highInclusive = false;
for (final token in source.split(RegExp(r'\s+'))) {
if (token.startsWith('>=')) {
low = Version.parse(token.substring(2));
lowInclusive = true;
} else if (token.startsWith('>')) {
low = Version.parse(token.substring(1));
lowInclusive = false;
} else if (token.startsWith('<=')) {
high = Version.parse(token.substring(2));
highInclusive = true;
} else if (token.startsWith('<')) {
high = Version.parse(token.substring(1));
highInclusive = false;
} else {
final exact = Version.parse(token);
return VersionRange(exact, exact, maxInclusive: true);
}
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
bool allows(Version version) {
final low = min;
if (low != null) {
final result = version.compareTo(low);
if (result < 0 || (result == 0 && !minInclusive)) return false;
}
final high = max;
if (high != null) {
final result = version.compareTo(high);
if (result > 0 || (result == 0 && !maxInclusive)) return false;
}
return true;
}
VersionRange? intersect(VersionRange other) {
var low = min;
var lowInclusive = minInclusive;
final otherLow = other.min;
if (otherLow != null) {
if (low == null || otherLow.compareTo(low) > 0) {
low = otherLow;
lowInclusive = other.minInclusive;
} else if (otherLow == low) {
lowInclusive = lowInclusive && other.minInclusive;
}
}
var high = max;
var highInclusive = maxInclusive;
final otherHigh = other.max;
if (otherHigh != null) {
if (high == null || otherHigh.compareTo(high) < 0) {
high = otherHigh;
highInclusive = other.maxInclusive;
} else if (otherHigh == high) {
highInclusive = highInclusive && other.maxInclusive;
}
}
if (low != null && high != null) {
final result = low.compareTo(high);
if (result > 0 || (result == 0 && !(lowInclusive && highInclusive))) return null;
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
@override
String toString() {
final parts = <String>[];
if (min != null) parts.add('${minInclusive ? '>=' : '>'}$min');
if (max != null) parts.add('${maxInclusive ? '<=' : '<'}$max');
return parts.isEmpty ? 'any' : parts.join(' ');
}
}
Version? pickVersion(VersionRange range, List<Version> available, {bool allowPre = false}) {
final fit = available.where((v) => range.allows(v) && (allowPre || v.pre == null)).toList()..sort();
return fit.isEmpty ? null : fit.last;
}
void main() {
final probes = ['0.0.3', '0.4.4', '0.4.5', '0.4.9', '0.5.0', '1.0.0', '1.5.0', '1.5.1', '2.0.9', '2.1.0', '2.9.9', '3.0.0'].map(Version.parse).toList();
for (final text in ['^2.1.0', '^0.4.5', '>=1.0.0 <=1.5.0']) {
final range = VersionRange.parse(text);
print('$text означает $range');
print('  допустимы: ${probes.where(range.allows).join(', ')}');
print('  недопустимы: ${probes.where((v) => !range.allows(v)).join(', ')}');
}
}
```

### Задание 1.2. Перенос генераторов: build_runner только в dev_dependencies

Файл `topic_1/1_2_build_runner_dev/dependency_sections.dart`:

```dart
const pubspec = """
dependencies:
flutter:
sdk: flutter
json_annotation: ^4.8.1
dio: ^5.4.1
dev_dependencies:
build_runner: ^2.4.8
json_serializable: ^6.7.1
flutter_test:
sdk: flutter
""";
void main() {
final runtime = <String>[];
final devOnly = <String>[];
var section = '';
for (final line in pubspec.split('\n')) {
if (RegExp(r'^[a-z_]+:').hasMatch(line)) {
section = line.split(':').first;
continue;
}
final match = RegExp(r'^  ([a-z0-9_]+):').firstMatch(line);
if (match == null) continue;
(section == 'dependencies' ? runtime : devOnly).add(match.group(1)!);
}
print('Попадают в релизную сборку (dependencies): ${runtime.join(', ')}');
print('Нужны только разработчику (dev_dependencies): ${devOnly.join(', ')}');
print('build_runner только запускает генераторы и создаёт файлы *.g.dart на этапе разработки.');
print('В приложение попадает уже готовый сгенерированный код, поэтому сам раннер в релизе не нужен.');
print('В dependencies он раздул бы граф зависимостей, замедлил разрешение версий и расширил поверхность атаки.');
}
```

### Задание 1.3. Фиксация точной версии path_provider

Файл `topic_1/1_3_exact_version/pubspec.yaml`:

```yaml
name: exact_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  path_provider: 2.1.2
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

### Задание 1.4. Конфликт транзитивных библиотек crypto: блок dependency_overrides

Файл `topic_1/1_4_crypto_conflict/pubspec.yaml`:

```yaml
name: conflict_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  library_a:
    path: packages/library_a
  library_b:
    path: packages/library_b
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
dependency_overrides:
  crypto: 3.0.0
flutter:
  uses-material-design: true
```

Файл `topic_1/1_4_crypto_conflict/crypto_conflict.dart`:

```dart
class Version implements Comparable<Version> {
const Version(this.major, this.minor, this.patch, [this.pre]);
final int major;
final int minor;
final int patch;
final String? pre;
factory Version.parse(String text) {
final trimmed = text.trim();
final dash = trimmed.indexOf('-');
final core = dash == -1 ? trimmed : trimmed.substring(0, dash);
final pre = dash == -1 ? null : trimmed.substring(dash + 1);
final parts = core.split('.');
if (parts.length != 3) {
throw FormatException('Некорректная версия: $text');
}
return Version(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]), pre);
}
@override
int compareTo(Version other) {
if (major != other.major) return major.compareTo(other.major);
if (minor != other.minor) return minor.compareTo(other.minor);
if (patch != other.patch) return patch.compareTo(other.patch);
final a = pre;
final b = other.pre;
if (a == b) return 0;
if (a == null) return 1;
if (b == null) return -1;
return a.compareTo(b);
}
@override
bool operator ==(Object other) => other is Version && compareTo(other) == 0;
@override
int get hashCode => Object.hash(major, minor, patch, pre);
@override
String toString() => '$major.$minor.$patch${pre == null ? '' : '-$pre'}';
}
class VersionRange {
const VersionRange(this.min, this.max, {this.minInclusive = true, this.maxInclusive = false});
final Version? min;
final Version? max;
final bool minInclusive;
final bool maxInclusive;
factory VersionRange.caret(String text) {
final base = Version.parse(text);
final Version upper;
if (base.major > 0) {
upper = Version(base.major + 1, 0, 0);
} else if (base.minor > 0) {
upper = Version(0, base.minor + 1, 0);
} else {
upper = Version(0, 0, base.patch + 1);
}
return VersionRange(base, upper);
}
factory VersionRange.parse(String text) {
final source = text.trim().replaceAll('"', '');
if (source == 'any') return const VersionRange(null, null);
if (source.startsWith('^')) return VersionRange.caret(source.substring(1));
Version? low;
Version? high;
var lowInclusive = true;
var highInclusive = false;
for (final token in source.split(RegExp(r'\s+'))) {
if (token.startsWith('>=')) {
low = Version.parse(token.substring(2));
lowInclusive = true;
} else if (token.startsWith('>')) {
low = Version.parse(token.substring(1));
lowInclusive = false;
} else if (token.startsWith('<=')) {
high = Version.parse(token.substring(2));
highInclusive = true;
} else if (token.startsWith('<')) {
high = Version.parse(token.substring(1));
highInclusive = false;
} else {
final exact = Version.parse(token);
return VersionRange(exact, exact, maxInclusive: true);
}
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
bool allows(Version version) {
final low = min;
if (low != null) {
final result = version.compareTo(low);
if (result < 0 || (result == 0 && !minInclusive)) return false;
}
final high = max;
if (high != null) {
final result = version.compareTo(high);
if (result > 0 || (result == 0 && !maxInclusive)) return false;
}
return true;
}
VersionRange? intersect(VersionRange other) {
var low = min;
var lowInclusive = minInclusive;
final otherLow = other.min;
if (otherLow != null) {
if (low == null || otherLow.compareTo(low) > 0) {
low = otherLow;
lowInclusive = other.minInclusive;
} else if (otherLow == low) {
lowInclusive = lowInclusive && other.minInclusive;
}
}
var high = max;
var highInclusive = maxInclusive;
final otherHigh = other.max;
if (otherHigh != null) {
if (high == null || otherHigh.compareTo(high) < 0) {
high = otherHigh;
highInclusive = other.maxInclusive;
} else if (otherHigh == high) {
highInclusive = highInclusive && other.maxInclusive;
}
}
if (low != null && high != null) {
final result = low.compareTo(high);
if (result > 0 || (result == 0 && !(lowInclusive && highInclusive))) return null;
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
@override
String toString() {
final parts = <String>[];
if (min != null) parts.add('${minInclusive ? '>=' : '>'}$min');
if (max != null) parts.add('${maxInclusive ? '<=' : '<'}$max');
return parts.isEmpty ? 'any' : parts.join(' ');
}
}
Version? pickVersion(VersionRange range, List<Version> available, {bool allowPre = false}) {
final fit = available.where((v) => range.allows(v) && (allowPre || v.pre == null)).toList()..sort();
return fit.isEmpty ? null : fit.last;
}
void main() {
final a = VersionRange.parse('^3.0.0');
final b = VersionRange.parse('^2.1.0');
final common = a.intersect(b);
print('Библиотека A требует crypto $a');
print('Библиотека B требует crypto $b');
print('Общий диапазон: ${common ?? 'пусто, конфликт версий'}');
if (common == null) {
print('Принудительный выбор версии 3.0.0:');
print('dependency_overrides:');
print('  crypto: 3.0.0');
print('Риск: библиотека B рассчитана на 2.x и может обращаться к удалённому API, ошибка проявится в рантайме');
}
}
```

### Задание 1.5. Антипаттерн версии any

Файл `topic_1/1_5_any_antipattern/any_risks.dart`:

```dart
const catalog = [[1, 2, 0], [1, 9, 0], [2, 0, 0], [3, 0, 0]];
List<int>? pickHighest(bool Function(List<int>) allowed) {
List<int>? best;
for (final version in catalog) {
if (!allowed(version)) continue;
if (best == null || version[0] > best[0] || (version[0] == best[0] && version[1] > best[1])) best = version;
}
return best;
}
void main() {
final withAny = pickHighest((version) => true);
final withCaret = pickHighest((version) => version[0] == 1 && version[1] >= 2);
print('Выбор при "any": ${withAny!.join('.')} (мажорная версия изменилась с 1 на ${withAny[0]})');
print('Выбор при "^1.2.0": ${withCaret!.join('.')}');
print('Риски any:');
print('1. Подтягиваются новые мажорные версии с ломающими изменениями.');
print('2. pub upgrade может сломать сборку без единого изменения в коде.');
print('3. Сборки перестают быть воспроизводимыми.');
print('4. Возрастает риск конфликтов с другими пакетами.');
print('5. Вредоносная или ошибочная версия принимается без ограничений.');
}
```


## Тема 2. Источники пакетов: pub.dev, Git, локальные пути и приватные реестры

### Задание 2.1. Подключение ветки feature из Git

Файл `topic_2/2_1_git_branch/pubspec.yaml`:

```yaml
name: git_branch_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  custom_ui_kit:
    git:
      url: https://github.com/company/custom_ui_kit.git
      ref: feature/dark-theme
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

### Задание 2.2. Фиксация по хэшу коммита

Файл `topic_2/2_2_git_sha/pubspec.yaml`:

```yaml
name: git_sha_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  custom_ui_kit:
    git:
      url: https://github.com/company/custom_ui_kit.git
      ref: 0123456789abcdef0123456789abcdef01234567
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

### Задание 2.3. Локальный модуль-пакет packages/my_math

Файл `topic_2/2_3_local_math_package/pubspec.yaml`:

```yaml
name: math_app
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  my_math:
    path: packages/my_math
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `topic_2/2_3_local_math_package/packages/my_math/pubspec.yaml`:

```yaml
name: my_math
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
```

Файл `topic_2/2_3_local_math_package/packages/my_math/lib/my_math.dart`:

```dart
int add(int a, int b) => a + b;
int gcd(int a, int b) => b == 0 ? a.abs() : gcd(b, a % b);
int factorial(int n) => n <= 1 ? 1 : n * factorial(n - 1);
```

### Задание 2.4. Переопределение публичного пакета на локальный форк

Файл `topic_2/2_4_local_fork/pubspec.yaml`:

```yaml
name: fork_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  http: ^1.2.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
dependency_overrides:
  http:
    path: ../forks/http
flutter:
  uses-material-design: true
```

### Задание 2.5. Декларация hosted-пакета с JFrog Artifactory

Файл `topic_2/2_5_hosted_jfrog/pubspec.yaml`:

```yaml
name: hosted_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  internal_auth:
    hosted:
      name: internal_auth
      url: https://company.jfrog.io/artifactory/api/pub/flutter-local
    version: ^2.0.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```


## Тема 3. Алгоритм разрешения конфликтов и роль pubspec.lock

### Задание 3.1. Анализ дерева через pub deps: глубина самого длинного пути

Файл `topic_3/3_1_deps_tree_depth/tree_depth.dart`:

```dart
import 'dart:io';
const sample = 'app 1.0.0\n|-- dio 5.4.1\n|   |-- async 2.11.0\n|   |   \'-- collection 1.18.0\n|   \'-- http_parser 4.0.2\n\'-- intl 0.19.0';
int treeDepth(String text) {
var depth = 0;
for (final line in text.split('\n')) {
final index = line.indexOf(RegExp(r'[A-Za-z]'));
if (index <= 0) continue;
final level = index ~/ 4;
if (level > depth) depth = level;
}
return depth;
}
Future<void> main() async {
var output = sample;
try {
final compact = await Process.run('flutter', ['pub', 'deps', '--style=compact'], runInShell: true);
if (compact.exitCode == 0) stdout.write(compact.stdout);
final result = await Process.run('flutter', ['pub', 'deps', '--style=tree'], runInShell: true);
if (result.exitCode == 0) output = result.stdout as String;
} catch (_) {
print('flutter недоступен, используется пример дерева');
}
print(output);
print('Глубина самого длинного пути транзитивных зависимостей: ${treeDepth(output)}');
}
```

### Задание 3.2. Эксперимент с обновлением shared_preferences

Файл `topic_3/3_2_upgrade_experiment/pubspec.yaml`:

```yaml
name: upgrade_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  shared_preferences: ^2.0.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `topic_3/3_2_upgrade_experiment/lock_version.dart`:

```dart
import 'dart:io';
void main(List<String> args) {
final package = args.isEmpty ? 'shared_preferences' : args.first;
final lock = File('pubspec.lock');
if (!lock.existsSync()) {
print('Файл pubspec.lock не найден, выполните flutter pub get');
return;
}
final block = RegExp('^  ${RegExp.escape(package)}:\\n(?:    .*\\n)+', multiLine: true).firstMatch(lock.readAsStringSync());
final version = block == null ? null : RegExp(r'version: "([^"]+)"').firstMatch(block.group(0)!)?.group(1);
print('$package в pubspec.lock: ${version ?? 'не найден'}');
}
```

### Задание 3.3. Аудит устаревших пакетов: pub outdated

Файл `topic_3/3_3_pub_outdated/outdated_columns.dart`:

```dart
import 'dart:convert';
import 'dart:io';
Future<void> main() async {
final result = await Process.run('flutter', ['pub', 'outdated', '--json'], runInShell: true);
if (result.exitCode != 0) {
stderr.write(result.stderr);
exit(result.exitCode);
}
final data = jsonDecode(result.stdout as String) as Map<String, dynamic>;
String version(Map<String, dynamic> item, String key) => (item[key] as Map<String, dynamic>?)?['version'] as String? ?? '-';
print('Package'.padRight(24) + 'Current'.padRight(12) + 'Upgradable'.padRight(12) + 'Resolvable'.padRight(12) + 'Latest');
for (final item in (data['packages'] as List<dynamic>).cast<Map<String, dynamic>>()) {
print((item['package'] as String).padRight(24) + version(item, 'current').padRight(12) + version(item, 'upgradable').padRight(12) + version(item, 'resolvable').padRight(12) + version(item, 'latest'));
}
print('Current: версия, установленная сейчас по pubspec.lock');
print('Upgradable: максимум, допустимый ограничениями из pubspec.yaml');
print('Resolvable: максимум, доступный после ослабления ограничений при совместимости с остальными пакетами');
print('Latest: последняя опубликованная версия');
}
```

### Задание 3.4. Удаление кэша зависимостей и восстановление проекта

Файл `topic_3/3_4_clean_pub_cache/clean_cache.sh`:

```bash
#!/usr/bin/env bash
set -e
dart pub cache clean --force
flutter pub get
echo "Кэш очищен, зависимости восстановлены"
```

### Задание 3.5. Проверка целостности хэша пакета flutter_lints

Файл `topic_3/3_5_lock_integrity/check_integrity.dart`:

```dart
import 'dart:io';
void main(List<String> args) {
final package = args.isEmpty ? 'flutter_lints' : args.first;
final lock = File('pubspec.lock');
if (!lock.existsSync()) {
print('Файл pubspec.lock не найден, выполните flutter pub get');
return;
}
final block = RegExp('^  ${RegExp.escape(package)}:\\n(?:    .*\\n)+', multiLine: true).firstMatch(lock.readAsStringSync());
if (block == null) {
print('Пакет $package не найден в pubspec.lock');
return;
}
final hash = RegExp(r'(?:sha256|integrity): "?([0-9a-f]{64})"?').firstMatch(block.group(0)!);
print('Контрольная сумма $package: ${hash?.group(1) ?? 'не найдена'}');
print('В актуальных версиях pub поле называется sha256 (в задании оно названо integrity).');
print('pub сверяет хэш скачанного архива с lock-файлом.');
print('Если архив на сервере подменили, хэш не совпадёт и установка прервётся: это защита от атак на цепочку поставок.');
}
```


## Тема 4. Кодогенерация и dev-инструментарий: связка build_runner

### Задание 4.1. Настройка связки json_serializable и генерация user.g.dart

Файл `topic_4/4_1_json_serializable/pubspec.yaml`:

```yaml
name: json_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  json_annotation: ^4.8.1
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  build_runner: ^2.4.8
  json_serializable: ^6.7.1
flutter:
  uses-material-design: true
```

Файл `topic_4/4_1_json_serializable/user.dart`:

```dart
import 'package:json_annotation/json_annotation.dart';
part 'user.g.dart';
@JsonSerializable()
class User {
const User({required this.id, required this.name});
final int id;
final String name;
factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);
Map<String, dynamic> toJson() => _$UserToJson(this);
}
void main() {
const user = User(id: 1, name: 'Анна');
print(user.toJson());
print(User.fromJson(user.toJson()).name);
}
```

Файл `topic_4/4_1_json_serializable/user.g.dart`:

```dart
part of 'user.dart';
User _$UserFromJson(Map<String, dynamic> json) => User(
id: (json['id'] as num).toInt(),
name: json['name'] as String,
);
Map<String, dynamic> _$UserToJson(User instance) => <String, dynamic>{
'id': instance.id,
'name': instance.name,
};
```

> Примечание: Файл user.g.dart создаётся командой dart run build_runner build --delete-conflicting-outputs; здесь показан его ожидаемый вид.

### Задание 4.2. Конфигурация build.yaml: поля в snake_case

Файл `topic_4/4_2_build_yaml_snake/build.yaml`:

```yaml
targets:
  $default:
    builders:
      json_serializable:
        options:
          field_rename: snake
```

### Задание 4.3. Очистка сгенерированного кода

Файл `topic_4/4_3_build_runner_clean/clean_build_runner.sh`:

```bash
#!/usr/bin/env bash
set -e
dart run build_runner clean
echo "Кэши build_runner очищены"
```

### Задание 4.4. Исключение кэшей сборщика из Git

Файл `topic_4/4_4_gitignore_build_cache/.gitignore`:

```text
.dart_tool/build/
```

### Задание 4.5. Замер времени генерации и роль директивы part

Файл `topic_4/4_5_track_performance/measure_build.dart`:

```dart
import 'dart:io';
Future<void> main() async {
final watch = Stopwatch()..start();
final result = await Process.run('dart', ['run', 'build_runner', 'build', '--track-performance', '--delete-conflicting-outputs'], runInShell: true);
watch.stop();
stdout.write(result.stdout);
stderr.write(result.stderr);
print('Код завершения: ${result.exitCode}, время генерации: ${watch.elapsedMilliseconds} мс');
print('Отчёт о времени шагов: .dart_tool/build/performance.html');
print('Директива part делает user.g.dart частью той же библиотеки, что и user.dart.');
print('Поэтому генератор видит приватные члены, а инкрементальная сборка пересоздаёт *.g.dart только для изменённых исходников.');
}
```


## Тема 5. Нативные плагины и связка с платформами (Gradle / CocoaPods)

### Задание 5.1. Плагин геолокации: изменения в Gradle после pub get

Файл `topic_5/5_1_geolocator_gradle/pubspec.yaml`:

```yaml
name: geo_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  geolocator: ^12.0.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `topic_5/5_1_geolocator_gradle/gradle_changes.dart`:

```dart
import 'dart:convert';
import 'dart:io';
void main() {
final deps = File('.flutter-plugins-dependencies');
if (deps.existsSync()) {
final data = jsonDecode(deps.readAsStringSync()) as Map<String, dynamic>;
final plugins = ((data['plugins'] as Map<String, dynamic>)['android'] as List<dynamic>).cast<Map<String, dynamic>>();
print('Плагины Android, подключённые после pub get: ${plugins.map((plugin) => plugin['name']).join(', ')}');
print('geolocator подключён: ${plugins.any((plugin) => (plugin['name'] as String).startsWith('geolocator'))}');
} else {
print('Файл .flutter-plugins-dependencies не найден, выполните flutter pub get');
}
for (final name in ['android/app/build.gradle', 'android/app/build.gradle.kts']) {
final file = File(name);
if (!file.existsSync()) continue;
print('Строки $name с настройками SDK:');
file.readAsLinesSync().where((line) => line.contains('minSdk') || line.contains('compileSdk')).forEach(print);
}
print('Вывод: сам файл build.gradle после pub get не меняется, плагин подключается автоматически через GeneratedPluginRegistrant и settings.gradle.');
print('Вручную нужно добавить разрешения ACCESS_FINE_LOCATION / ACCESS_COARSE_LOCATION и при необходимости поднять compileSdk.');
}
```

### Задание 5.2. Подъём minSdkVersion для local_auth

Файл `topic_5/5_2_min_sdk_23/android/app/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = 23
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
```

### Задание 5.3. Диагностика CocoaPods: pod outdated

Файл `topic_5/5_3_pod_outdated/pod_outdated.dart`:

```dart
import 'dart:io';
Future<void> main() async {
final result = await Process.run('pod', ['outdated'], workingDirectory: 'ios', runInShell: true);
final output = '${result.stdout}${result.stderr}';
print(output);
final lines = output.split('\n').where((line) => line.contains('Flutter') || line.contains('FlutterPluginRegistrant')).toList();
print('Нативные зависимости, связанные с фреймворком Flutter:');
if (lines.isEmpty) {
print('в списке не найдены (выполните flutter pub get и pod install)');
} else {
lines.forEach(print);
}
}
```

### Задание 5.4. Плагин camera: разрешения в манифесте Android и Info.plist

Файл `topic_5/5_4_camera_permissions/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.RECORD_AUDIO"/>
<application
android:label="my_app"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

Файл `topic_5/5_4_camera_permissions/Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
<key>CFBundleDevelopmentRegion</key>
<string>$(DEVELOPMENT_LANGUAGE)</string>
<key>CFBundleDisplayName</key>
<string>My App</string>
<key>CFBundleExecutable</key>
<string>$(EXECUTABLE_NAME)</string>
<key>CFBundleIdentifier</key>
<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
<key>CFBundleInfoDictionaryVersion</key>
<string>6.0</string>
<key>CFBundleName</key>
<string>my_app</string>
<key>CFBundlePackageType</key>
<string>APPL</string>
<key>CFBundleShortVersionString</key>
<string>$(FLUTTER_BUILD_NAME)</string>
<key>CFBundleSignature</key>
<string>????</string>
<key>CFBundleVersion</key>
<string>$(FLUTTER_BUILD_NUMBER)</string>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>
<key>UIMainStoryboardFile</key>
<string>Main</string>
<key>NSCameraUsageDescription</key>
<string>Камера нужна для съёмки документов</string>
<key>NSMicrophoneUsageDescription</key>
<string>Микрофон нужен для записи видео</string>
<key>UISupportedInterfaceOrientations</key>
<array>
<string>UIInterfaceOrientationPortrait</string>
<string>UIInterfaceOrientationLandscapeLeft</string>
<string>UIInterfaceOrientationLandscapeRight</string>
</array>
<key>UIViewControllerBasedStatusBarAppearance</key>
<false/>
<key>CADisableMinimumFrameDurationOnPhone</key>
<true/>
<key>UIApplicationSupportsIndirectInputEvents</key>
<true/>
</dict>
</plist>
```

### Задание 5.5. Сборка Web при наличии плагина без поддержки Web

Файл `topic_5/5_5_web_build_check/web_build_check.dart`:

```dart
import 'dart:convert';
import 'dart:io';
Future<void> main() async {
final file = File('.flutter-plugins-dependencies');
if (file.existsSync()) {
final data = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
final plugins = data['plugins'] as Map<String, dynamic>;
Set<String> names(String platform) => ((plugins[platform] as List<dynamic>?) ?? <dynamic>[]).map((plugin) => (plugin as Map<String, dynamic>)['name'] as String).toSet();
final missing = names('android').difference(names('web'));
print('Плагины без поддержки Web: ${missing.isEmpty ? 'нет' : missing.join(', ')}');
}
final result = await Process.run('flutter', ['build', 'web'], runInShell: true);
print('flutter build web завершился с кодом ${result.exitCode}');
print('Сборка, как правило, проходит, но вызов метода плагина без web-реализации в браузере бросает MissingPluginException.');
print('Решение: проверять kIsWeb перед вызовом плагина.');
}
```


## Блок 1 (задания 1–10). Версионирование, SemVer и разрешение конфликтов

### Блок 1. Задание 1. Разрешение тупика зависимостей intl: dependency_overrides и риски

Файл `block_1/b01_intl_deadlock/pubspec.yaml`:

```yaml
name: intl_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  package_a:
    path: packages/package_a
  package_b:
    path: packages/package_b
  intl: ^0.19.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
dependency_overrides:
  intl: 0.19.0
flutter:
  uses-material-design: true
```

Файл `block_1/b01_intl_deadlock/intl_deadlock.dart`:

```dart
class Version implements Comparable<Version> {
const Version(this.major, this.minor, this.patch, [this.pre]);
final int major;
final int minor;
final int patch;
final String? pre;
factory Version.parse(String text) {
final trimmed = text.trim();
final dash = trimmed.indexOf('-');
final core = dash == -1 ? trimmed : trimmed.substring(0, dash);
final pre = dash == -1 ? null : trimmed.substring(dash + 1);
final parts = core.split('.');
if (parts.length != 3) {
throw FormatException('Некорректная версия: $text');
}
return Version(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]), pre);
}
@override
int compareTo(Version other) {
if (major != other.major) return major.compareTo(other.major);
if (minor != other.minor) return minor.compareTo(other.minor);
if (patch != other.patch) return patch.compareTo(other.patch);
final a = pre;
final b = other.pre;
if (a == b) return 0;
if (a == null) return 1;
if (b == null) return -1;
return a.compareTo(b);
}
@override
bool operator ==(Object other) => other is Version && compareTo(other) == 0;
@override
int get hashCode => Object.hash(major, minor, patch, pre);
@override
String toString() => '$major.$minor.$patch${pre == null ? '' : '-$pre'}';
}
class VersionRange {
const VersionRange(this.min, this.max, {this.minInclusive = true, this.maxInclusive = false});
final Version? min;
final Version? max;
final bool minInclusive;
final bool maxInclusive;
factory VersionRange.caret(String text) {
final base = Version.parse(text);
final Version upper;
if (base.major > 0) {
upper = Version(base.major + 1, 0, 0);
} else if (base.minor > 0) {
upper = Version(0, base.minor + 1, 0);
} else {
upper = Version(0, 0, base.patch + 1);
}
return VersionRange(base, upper);
}
factory VersionRange.parse(String text) {
final source = text.trim().replaceAll('"', '');
if (source == 'any') return const VersionRange(null, null);
if (source.startsWith('^')) return VersionRange.caret(source.substring(1));
Version? low;
Version? high;
var lowInclusive = true;
var highInclusive = false;
for (final token in source.split(RegExp(r'\s+'))) {
if (token.startsWith('>=')) {
low = Version.parse(token.substring(2));
lowInclusive = true;
} else if (token.startsWith('>')) {
low = Version.parse(token.substring(1));
lowInclusive = false;
} else if (token.startsWith('<=')) {
high = Version.parse(token.substring(2));
highInclusive = true;
} else if (token.startsWith('<')) {
high = Version.parse(token.substring(1));
highInclusive = false;
} else {
final exact = Version.parse(token);
return VersionRange(exact, exact, maxInclusive: true);
}
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
bool allows(Version version) {
final low = min;
if (low != null) {
final result = version.compareTo(low);
if (result < 0 || (result == 0 && !minInclusive)) return false;
}
final high = max;
if (high != null) {
final result = version.compareTo(high);
if (result > 0 || (result == 0 && !maxInclusive)) return false;
}
return true;
}
VersionRange? intersect(VersionRange other) {
var low = min;
var lowInclusive = minInclusive;
final otherLow = other.min;
if (otherLow != null) {
if (low == null || otherLow.compareTo(low) > 0) {
low = otherLow;
lowInclusive = other.minInclusive;
} else if (otherLow == low) {
lowInclusive = lowInclusive && other.minInclusive;
}
}
var high = max;
var highInclusive = maxInclusive;
final otherHigh = other.max;
if (otherHigh != null) {
if (high == null || otherHigh.compareTo(high) < 0) {
high = otherHigh;
highInclusive = other.maxInclusive;
} else if (otherHigh == high) {
highInclusive = highInclusive && other.maxInclusive;
}
}
if (low != null && high != null) {
final result = low.compareTo(high);
if (result > 0 || (result == 0 && !(lowInclusive && highInclusive))) return null;
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
@override
String toString() {
final parts = <String>[];
if (min != null) parts.add('${minInclusive ? '>=' : '>'}$min');
if (max != null) parts.add('${maxInclusive ? '<=' : '<'}$max');
return parts.isEmpty ? 'any' : parts.join(' ');
}
}
Version? pickVersion(VersionRange range, List<Version> available, {bool allowPre = false}) {
final fit = available.where((v) => range.allows(v) && (allowPre || v.pre == null)).toList()..sort();
return fit.isEmpty ? null : fit.last;
}
void main() {
final a = VersionRange.parse('^0.18.0');
final b = VersionRange.parse('^0.19.0');
print('Пакет A требует intl $a');
print('Пакет B требует intl $b');
print('Пересечение: ${a.intersect(b) ?? 'пусто, pub не может подобрать версию'}');
print('Решение:');
print('dependency_overrides:');
print('  intl: 0.19.0');
print('Риски: пакет A написан под 0.18.x и может вызывать API, удалённый в 0.19.');
print('Ошибка проявится только в рантайме, поэтому нужно прогнать тесты и проверить код пакета A.');
}
```

### Блок 1. Задание 2. Пре-релиз flutter_bloc 9.0.0-alpha.1

Файл `block_1/b02_prerelease_version/pubspec.yaml`:

```yaml
name: prerelease_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  flutter_bloc: 9.0.0-alpha.1
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `block_1/b02_prerelease_version/prerelease_check.dart`:

```dart
class Version implements Comparable<Version> {
const Version(this.major, this.minor, this.patch, [this.pre]);
final int major;
final int minor;
final int patch;
final String? pre;
factory Version.parse(String text) {
final trimmed = text.trim();
final dash = trimmed.indexOf('-');
final core = dash == -1 ? trimmed : trimmed.substring(0, dash);
final pre = dash == -1 ? null : trimmed.substring(dash + 1);
final parts = core.split('.');
if (parts.length != 3) {
throw FormatException('Некорректная версия: $text');
}
return Version(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]), pre);
}
@override
int compareTo(Version other) {
if (major != other.major) return major.compareTo(other.major);
if (minor != other.minor) return minor.compareTo(other.minor);
if (patch != other.patch) return patch.compareTo(other.patch);
final a = pre;
final b = other.pre;
if (a == b) return 0;
if (a == null) return 1;
if (b == null) return -1;
return a.compareTo(b);
}
@override
bool operator ==(Object other) => other is Version && compareTo(other) == 0;
@override
int get hashCode => Object.hash(major, minor, patch, pre);
@override
String toString() => '$major.$minor.$patch${pre == null ? '' : '-$pre'}';
}
class VersionRange {
const VersionRange(this.min, this.max, {this.minInclusive = true, this.maxInclusive = false});
final Version? min;
final Version? max;
final bool minInclusive;
final bool maxInclusive;
factory VersionRange.caret(String text) {
final base = Version.parse(text);
final Version upper;
if (base.major > 0) {
upper = Version(base.major + 1, 0, 0);
} else if (base.minor > 0) {
upper = Version(0, base.minor + 1, 0);
} else {
upper = Version(0, 0, base.patch + 1);
}
return VersionRange(base, upper);
}
factory VersionRange.parse(String text) {
final source = text.trim().replaceAll('"', '');
if (source == 'any') return const VersionRange(null, null);
if (source.startsWith('^')) return VersionRange.caret(source.substring(1));
Version? low;
Version? high;
var lowInclusive = true;
var highInclusive = false;
for (final token in source.split(RegExp(r'\s+'))) {
if (token.startsWith('>=')) {
low = Version.parse(token.substring(2));
lowInclusive = true;
} else if (token.startsWith('>')) {
low = Version.parse(token.substring(1));
lowInclusive = false;
} else if (token.startsWith('<=')) {
high = Version.parse(token.substring(2));
highInclusive = true;
} else if (token.startsWith('<')) {
high = Version.parse(token.substring(1));
highInclusive = false;
} else {
final exact = Version.parse(token);
return VersionRange(exact, exact, maxInclusive: true);
}
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
bool allows(Version version) {
final low = min;
if (low != null) {
final result = version.compareTo(low);
if (result < 0 || (result == 0 && !minInclusive)) return false;
}
final high = max;
if (high != null) {
final result = version.compareTo(high);
if (result > 0 || (result == 0 && !maxInclusive)) return false;
}
return true;
}
VersionRange? intersect(VersionRange other) {
var low = min;
var lowInclusive = minInclusive;
final otherLow = other.min;
if (otherLow != null) {
if (low == null || otherLow.compareTo(low) > 0) {
low = otherLow;
lowInclusive = other.minInclusive;
} else if (otherLow == low) {
lowInclusive = lowInclusive && other.minInclusive;
}
}
var high = max;
var highInclusive = maxInclusive;
final otherHigh = other.max;
if (otherHigh != null) {
if (high == null || otherHigh.compareTo(high) < 0) {
high = otherHigh;
highInclusive = other.maxInclusive;
} else if (otherHigh == high) {
highInclusive = highInclusive && other.maxInclusive;
}
}
if (low != null && high != null) {
final result = low.compareTo(high);
if (result > 0 || (result == 0 && !(lowInclusive && highInclusive))) return null;
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
@override
String toString() {
final parts = <String>[];
if (min != null) parts.add('${minInclusive ? '>=' : '>'}$min');
if (max != null) parts.add('${maxInclusive ? '<=' : '<'}$max');
return parts.isEmpty ? 'any' : parts.join(' ');
}
}
Version? pickVersion(VersionRange range, List<Version> available, {bool allowPre = false}) {
final fit = available.where((v) => range.allows(v) && (allowPre || v.pre == null)).toList()..sort();
return fit.isEmpty ? null : fit.last;
}
void main() {
final catalog = ['8.1.3', '8.1.6', '9.0.0-alpha.1'].map(Version.parse).toList();
final caret = VersionRange.parse('^8.1.3');
print('Для ^8.1.3 выбирается: ${pickVersion(caret, catalog)}');
print('Пре-релиз каретка не выбирает: ${pickVersion(VersionRange.parse('^9.0.0'), catalog) ?? 'версия 9 не найдена среди стабильных'}');
print('9.0.0-alpha.1 меньше 9.0.0: ${Version.parse('9.0.0-alpha.1').compareTo(Version.parse('9.0.0')) < 0}');
print('Для пре-релиза версия фиксируется точно: flutter_bloc: 9.0.0-alpha.1');
}
```

### Блок 1. Задание 3. Аудит безопасности зависимостей

Файл `block_1/b03_security_audit/audit_dependencies.dart`:

```dart
import 'dart:io';
class Version implements Comparable<Version> {
const Version(this.major, this.minor, this.patch, [this.pre]);
final int major;
final int minor;
final int patch;
final String? pre;
factory Version.parse(String text) {
final trimmed = text.trim();
final dash = trimmed.indexOf('-');
final core = dash == -1 ? trimmed : trimmed.substring(0, dash);
final pre = dash == -1 ? null : trimmed.substring(dash + 1);
final parts = core.split('.');
if (parts.length != 3) {
throw FormatException('Некорректная версия: $text');
}
return Version(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]), pre);
}
@override
int compareTo(Version other) {
if (major != other.major) return major.compareTo(other.major);
if (minor != other.minor) return minor.compareTo(other.minor);
if (patch != other.patch) return patch.compareTo(other.patch);
final a = pre;
final b = other.pre;
if (a == b) return 0;
if (a == null) return 1;
if (b == null) return -1;
return a.compareTo(b);
}
@override
bool operator ==(Object other) => other is Version && compareTo(other) == 0;
@override
int get hashCode => Object.hash(major, minor, patch, pre);
@override
String toString() => '$major.$minor.$patch${pre == null ? '' : '-$pre'}';
}
class VersionRange {
const VersionRange(this.min, this.max, {this.minInclusive = true, this.maxInclusive = false});
final Version? min;
final Version? max;
final bool minInclusive;
final bool maxInclusive;
factory VersionRange.caret(String text) {
final base = Version.parse(text);
final Version upper;
if (base.major > 0) {
upper = Version(base.major + 1, 0, 0);
} else if (base.minor > 0) {
upper = Version(0, base.minor + 1, 0);
} else {
upper = Version(0, 0, base.patch + 1);
}
return VersionRange(base, upper);
}
factory VersionRange.parse(String text) {
final source = text.trim().replaceAll('"', '');
if (source == 'any') return const VersionRange(null, null);
if (source.startsWith('^')) return VersionRange.caret(source.substring(1));
Version? low;
Version? high;
var lowInclusive = true;
var highInclusive = false;
for (final token in source.split(RegExp(r'\s+'))) {
if (token.startsWith('>=')) {
low = Version.parse(token.substring(2));
lowInclusive = true;
} else if (token.startsWith('>')) {
low = Version.parse(token.substring(1));
lowInclusive = false;
} else if (token.startsWith('<=')) {
high = Version.parse(token.substring(2));
highInclusive = true;
} else if (token.startsWith('<')) {
high = Version.parse(token.substring(1));
highInclusive = false;
} else {
final exact = Version.parse(token);
return VersionRange(exact, exact, maxInclusive: true);
}
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
bool allows(Version version) {
final low = min;
if (low != null) {
final result = version.compareTo(low);
if (result < 0 || (result == 0 && !minInclusive)) return false;
}
final high = max;
if (high != null) {
final result = version.compareTo(high);
if (result > 0 || (result == 0 && !maxInclusive)) return false;
}
return true;
}
VersionRange? intersect(VersionRange other) {
var low = min;
var lowInclusive = minInclusive;
final otherLow = other.min;
if (otherLow != null) {
if (low == null || otherLow.compareTo(low) > 0) {
low = otherLow;
lowInclusive = other.minInclusive;
} else if (otherLow == low) {
lowInclusive = lowInclusive && other.minInclusive;
}
}
var high = max;
var highInclusive = maxInclusive;
final otherHigh = other.max;
if (otherHigh != null) {
if (high == null || otherHigh.compareTo(high) < 0) {
high = otherHigh;
highInclusive = other.maxInclusive;
} else if (otherHigh == high) {
highInclusive = highInclusive && other.maxInclusive;
}
}
if (low != null && high != null) {
final result = low.compareTo(high);
if (result > 0 || (result == 0 && !(lowInclusive && highInclusive))) return null;
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
@override
String toString() {
final parts = <String>[];
if (min != null) parts.add('${minInclusive ? '>=' : '>'}$min');
if (max != null) parts.add('${maxInclusive ? '<=' : '<'}$max');
return parts.isEmpty ? 'any' : parts.join(' ');
}
}
Version? pickVersion(VersionRange range, List<Version> available, {bool allowPre = false}) {
final fit = available.where((v) => range.allows(v) && (allowPre || v.pre == null)).toList()..sort();
return fit.isEmpty ? null : fit.last;
}
class Advisory {
const Advisory(this.package, this.affected, this.description);
final String package;
final VersionRange affected;
final String description;
}
Map<String, Version> readLock() {
final lock = File('pubspec.lock');
if (!lock.existsSync()) return {'dio': Version.parse('5.4.1'), 'intl': Version.parse('0.19.0')};
final result = <String, Version>{};
final pattern = RegExp(r'^  ([a-z0-9_]+):\n(?:    .*\n)*?    version: "([^"]+)"', multiLine: true);
for (final match in pattern.allMatches(lock.readAsStringSync())) {
try {
result[match.group(1)!] = Version.parse(match.group(2)!);
} on FormatException {
continue;
}
}
return result;
}
void main() {
final advisories = [Advisory('dio', VersionRange.parse('>=5.0.0 <5.4.2'), 'учебная запись об уязвимости; замените данными из базы OSV или pub.dev advisories')];
final installed = readLock();
var found = 0;
for (final advisory in advisories) {
final version = installed[advisory.package];
if (version != null && advisory.affected.allows(version)) {
print('УЯЗВИМО: ${advisory.package} $version: ${advisory.description}');
found++;
}
}
print('Проверено пакетов: ${installed.length}, найдено проблем: $found');
print('Внешние сканеры: osv-scanner --lockfile=pubspec.lock, GitHub Dependabot alerts, dart pub audit (в новых версиях SDK).');
exit(found == 0 ? 0 : 1);
}
```

### Блок 1. Задание 4. Откат версии dio на один минорный релиз

Файл `block_1/b04_downgrade_dio/pubspec.yaml`:

```yaml
name: downgrade_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  dio: ">=5.3.0 <5.4.0"
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `block_1/b04_downgrade_dio/downgrade.sh`:

```bash
#!/usr/bin/env bash
set -e
flutter pub downgrade dio
flutter pub get
grep -A8 "^  dio:" pubspec.lock
```

### Блок 1. Задание 5. Блокировка изменений pubspec.lock в CI

Файл `block_1/b05_enforce_lockfile/ci.yml`:

```yaml
name: ci
on:
  pull_request:
    branches: [main]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: stable
      - run: flutter pub get --enforce-lockfile
      - run: flutter analyze
      - run: flutter test
```

### Блок 1. Задание 6. Выявление дублирующихся библиотек

Файл `block_1/b06_duplicate_packages/find_duplicates.dart`:

```dart
import 'dart:convert';
import 'dart:io';
const groups = <String, List<String>>{
'HTTP-клиенты': ['http', 'dio', 'chopper', 'retrofit'],
'Управление состоянием': ['provider', 'flutter_bloc', 'riverpod', 'get'],
'Локальное хранилище': ['shared_preferences', 'hive', 'sembast'],
'Работа с изображениями': ['cached_network_image', 'extended_image'],
};
Future<void> main() async {
var names = <String>{'http', 'dio', 'provider', 'hive'};
final result = await Process.run('flutter', ['pub', 'deps', '--json'], runInShell: true);
if (result.exitCode == 0) {
final data = jsonDecode(result.stdout as String) as Map<String, dynamic>;
names = (data['packages'] as List<dynamic>).map((item) => (item as Map<String, dynamic>)['name'] as String).toSet();
} else {
print('flutter недоступен, используется пример набора пакетов');
}
var found = false;
groups.forEach((group, members) {
final used = members.where(names.contains).toList();
if (used.length > 1) {
found = true;
print('$group: ${used.join(' + ')}');
}
});
if (!found) print('Дублирующихся по назначению библиотек не найдено');
}
```

### Блок 1. Задание 7. Поиск не-Null-Safe библиотек

Файл `block_1/b07_null_safety_check/null_safety_check.dart`:

```dart
import 'dart:io';
bool supportsNullSafety(String sdkConstraint) {
final match = RegExp(r'>=\s*(\d+)\.(\d+)\.(\d+)').firstMatch(sdkConstraint) ?? RegExp(r'\^\s*(\d+)\.(\d+)\.(\d+)').firstMatch(sdkConstraint);
if (match == null) return false;
final major = int.parse(match.group(1)!);
final minor = int.parse(match.group(2)!);
return major > 2 || (major == 2 && minor >= 12);
}
Future<void> main() async {
for (final sdk in ['>=2.7.0 <3.0.0', '>=2.12.0 <4.0.0', '^3.3.0']) {
print('sdk: "$sdk" => ${supportsNullSafety(sdk) ? 'Sound Null Safety поддерживается' : 'нет поддержки Null Safety'}');
}
print('Проверка зависимостей проекта:');
final result = await Process.run('dart', ['pub', 'outdated', '--mode=null-safety'], runInShell: true);
print(result.stdout);
stderr.write(result.stderr);
}
```

### Блок 1. Задание 8. Ограничение платформенной совместимости секцией platforms

Файл `block_1/b08_platforms_section/pubspec.yaml`:

```yaml
name: platforms_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
platforms:
  android:
  ios:
flutter:
  uses-material-design: true
```

### Блок 1. Задание 9. Контроль размера бандла: --analyze-size

Файл `block_1/b09_analyze_size/analyze_size.dart`:

```dart
import 'dart:convert';
import 'dart:io';
Future<void> main() async {
final build = await Process.run('flutter', ['build', 'apk', '--analyze-size', '--target-platform', 'android-arm64'], runInShell: true);
stdout.write(build.stdout);
final home = Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'] ?? '.';
final dir = Directory('$home/.flutter-devtools');
if (!dir.existsSync()) {
print('Каталог с отчётами не найден: ${dir.path}');
return;
}
final reports = dir.listSync().whereType<File>().where((file) => file.path.contains('code-size-analysis')).toList()..sort((a, b) => a.lastModifiedSync().compareTo(b.lastModifiedSync()));
if (reports.isEmpty) {
print('JSON-отчёт не найден');
return;
}
final sizes = <String, int>{};
void walk(Map<String, dynamic> node) {
final name = node['n'] as String? ?? '';
final value = (node['value'] as num?)?.toInt() ?? 0;
if (name.startsWith('package:')) {
sizes[name] = (sizes[name] ?? 0) + value;
return;
}
for (final child in (node['children'] as List<dynamic>? ?? <dynamic>[]).cast<Map<String, dynamic>>()) {
walk(child);
}
}
walk(jsonDecode(reports.last.readAsStringSync()) as Map<String, dynamic>);
final top = sizes.entries.toList()..sort((a, b) => b.value.compareTo(a.value));
print('Самые тяжёлые библиотеки:');
for (final entry in top.take(5)) {
print('${entry.key}: ${(entry.value / 1048576).toStringAsFixed(2)} МБ');
}
}
```

### Блок 1. Задание 10. Миграция на shared_preferences: адаптер совместимости

Файл `block_1/b10_prefs_adapter/prefs_adapter.dart`:

```dart
import 'package:shared_preferences/shared_preferences.dart';
abstract class KeyValueStore {
String? getString(String key);
int? getInt(String key);
Future<void> setString(String key, String value);
Future<void> setInt(String key, int value);
}
class LegacyPrefs {
final Map<String, Object> _box = <String, Object>{};
Object? read(String key) => _box[key];
void write(String key, Object value) => _box[key] = value;
}
class LegacyPrefsAdapter implements KeyValueStore {
LegacyPrefsAdapter(this._legacy);
final LegacyPrefs _legacy;
@override
String? getString(String key) {
final value = _legacy.read(key);
return value is String ? value : null;
}
@override
int? getInt(String key) {
final value = _legacy.read(key);
return value is int ? value : null;
}
@override
Future<void> setString(String key, String value) async => _legacy.write(key, value);
@override
Future<void> setInt(String key, int value) async => _legacy.write(key, value);
}
class SharedPrefsStore implements KeyValueStore {
SharedPrefsStore(this._prefs);
final SharedPreferences _prefs;
@override
String? getString(String key) => _prefs.getString(key);
@override
int? getInt(String key) => _prefs.getInt(key);
@override
Future<void> setString(String key, String value) => _prefs.setString(key, value);
@override
Future<void> setInt(String key, int value) => _prefs.setInt(key, value);
}
Future<void> migrate(KeyValueStore from, KeyValueStore to, List<String> stringKeys, List<String> intKeys) async {
for (final key in stringKeys) {
final value = from.getString(key);
if (value != null) await to.setString(key, value);
}
for (final key in intKeys) {
final value = from.getInt(key);
if (value != null) await to.setInt(key, value);
}
}
Future<void> main() async {
final legacy = LegacyPrefsAdapter(LegacyPrefs());
await legacy.setString('theme', 'dark');
await legacy.setInt('launches', 3);
SharedPreferences.setMockInitialValues(<String, Object>{});
final modern = SharedPrefsStore(await SharedPreferences.getInstance());
await migrate(legacy, modern, ['theme'], ['launches']);
print('theme=${modern.getString('theme')}, launches=${modern.getInt('launches')}');
}
```


## Блок 2 (задания 11–20). Мультимодульные монорепозитории и Git-пакеты

### Блок 2. Задание 11. Проектирование монорепозитория: app и три локальных пакета

Файл `block_2/b11_monorepo_scaffold/create_monorepo.dart`:

```dart
import 'dart:io';
String pubspecFor(String name, List<String> pathDeps, {bool flutter = false}) {
final buffer = StringBuffer('name: $name\ndescription: Модуль $name\nversion: 0.0.1\npublish_to: none\nenvironment:\n  sdk: ">=3.3.0 <4.0.0"\ndependencies:\n');
if (flutter) buffer.write('  flutter:\n    sdk: flutter\n');
for (final dep in pathDeps) {
buffer.write('  $dep:\n    path: ../packages/$dep\n');
}
return buffer.toString();
}
void main(List<String> args) {
final root = args.isEmpty ? 'monorepo' : args.first;
const packages = <String, List<String>>{'core_utils': [], 'api_client': ['core_utils'], 'ui_kit': ['core_utils']};
packages.forEach((name, deps) {
final dir = Directory('$root/packages/$name/lib')..createSync(recursive: true);
File('$root/packages/$name/pubspec.yaml').writeAsStringSync(pubspecFor(name, deps));
File('${dir.path}/$name.dart').writeAsStringSync('String describe() => \'$name\';\n');
});
Directory('$root/app/lib').createSync(recursive: true);
File('$root/app/pubspec.yaml').writeAsStringSync(pubspecFor('app', packages.keys.toList(), flutter: true));
File('$root/app/lib/main.dart').writeAsStringSync('void main() {}\n');
final tree = Directory(root).listSync(recursive: true).map((entity) => entity.path).toList()..sort();
tree.forEach(print);
}
```

### Блок 2. Задание 12. Сквозные относительные пути: ui_kit зависит от core_utils

Файл `block_2/b12_relative_paths/packages/ui_kit/pubspec.yaml`:

```yaml
name: ui_kit
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  core_utils:
    path: ../core_utils
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `block_2/b12_relative_paths/packages/core_utils/pubspec.yaml`:

```yaml
name: core_utils
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
```

### Блок 2. Задание 13. Git-пакет GitLab с авторизацией по SSH-ключу

Файл `block_2/b13_git_ssh/pubspec.yaml`:

```yaml
name: ssh_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  private_kit:
    git:
      url: git@gitlab.com:company/private_kit.git
      ref: main
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

### Блок 2. Задание 14. Интеграция Melos для монорепозитория

Файл `block_2/b14_melos/melos.yaml`:

```yaml
name: workspace
packages:
  - app
  - packages/**
scripts:
  get:
    run: melos exec -- flutter pub get
    description: Выполнить pub get во всех пакетах
  test:
    run: melos exec -c 1 -- flutter test
    description: Запустить тесты во всех пакетах
    packageFilters:
      dirExists: test
```

Файл `block_2/b14_melos/pubspec.yaml`:

```yaml
name: workspace
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dev_dependencies:
  melos: ^6.0.0
```

### Блок 2. Задание 15. Сухая публикация пакета (dry run)

Файл `block_2/b15_publish_dry_run/publish_check.sh`:

```bash
#!/usr/bin/env bash
set -e
dart pub publish --dry-run
echo "Пакет готов к публикации, если предупреждений и ошибок нет"
```

### Блок 2. Задание 16. Исключение служебных файлов пакета: .pubignore

Файл `block_2/b16_pubignore/.pubignore`:

```text
test/assets/
tool/
scripts/
*.local.yaml
.env
```

### Блок 2. Задание 17. README и CHANGELOG для Pub Points

Файл `block_2/b17_pub_points_docs/pubspec.yaml`:

```yaml
name: my_math_kit
description: "Небольшой набор математических функций: НОД, факториал и процентные вычисления для приложений на Dart и Flutter."
repository: https://github.com/company/my_math_kit
issue_tracker: https://github.com/company/my_math_kit/issues
version: 1.0.0
environment:
  sdk: ">=3.3.0 <4.0.0"
```

Файл `block_2/b17_pub_points_docs/README.md`:

```text
# my_math_kit
Небольшой набор математических функций для Dart и Flutter.
## Возможности
- наибольший общий делитель: `gcd(a, b)`
- факториал: `factorial(n)`
- процент от числа: `percentOf(value, percent)`
## Начало работы
Добавьте зависимость командой `dart pub add my_math_kit`.
## Использование
Импортируйте библиотеку `import 'package:my_math_kit/my_math_kit.dart';` и вызовите функцию, например `gcd(12, 18)` вернёт 6.
## Дополнительная информация
Документация API: https://pub.dev/documentation/my_math_kit/latest/
Сообщения об ошибках принимаются в трекере задач репозитория.
```

Файл `block_2/b17_pub_points_docs/CHANGELOG.md`:

```text
## 1.0.0
- Первый стабильный релиз.
- Добавлены функции gcd, factorial и percentOf.
## 0.1.0
- Первая предварительная версия.
```

Файл `block_2/b17_pub_points_docs/LICENSE`:

```text
MIT License
Copyright (c) 2026 Company
Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software.
```

### Блок 2. Задание 18. Сквозное версионирование монорепозитория: единый скрипт обновления версий

Файл `block_2/b18_bump_versions/bump_versions.dart`:

```dart
import 'dart:io';
String bumpPubspec(String text, String version, {bool incrementBuild = false}) {
return text.replaceFirstMapped(RegExp(r'^version:\s*([^\s+]+)(?:\+(\d+))?', multiLine: true), (match) {
final build = match[2];
if (build == null) return 'version: $version';
return 'version: $version+${incrementBuild ? int.parse(build) + 1 : int.parse(build)}';
});
}
void main(List<String> args) {
if (args.isEmpty) {
print('Использование: dart run bump_versions.dart <версия> [--build]');
return;
}
final version = args.first;
final incrementBuild = args.contains('--build');
final files = Directory('.').listSync(recursive: true).whereType<File>().where((file) => file.path.endsWith('pubspec.yaml') && !file.path.contains('.dart_tool') && !file.path.contains('/build/')).toList();
final names = <String>{};
for (final file in files) {
final match = RegExp(r'^name:\s*(\S+)', multiLine: true).firstMatch(file.readAsStringSync());
if (match != null) names.add(match.group(1)!);
}
var changed = 0;
for (final file in files) {
final original = file.readAsStringSync();
final updated = bumpPubspec(original, version, incrementBuild: incrementBuild);
if (updated != original) {
file.writeAsStringSync(updated);
changed++;
print('Обновлён ${file.path}');
}
}
print('Версия $version записана в файлов: $changed');
}
```

### Блок 2. Задание 19. Тестирование локального плагина через папку example/

Файл `block_2/b19_plugin_example/example/pubspec.yaml`:

```yaml
name: my_plugin_example
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  my_plugin:
    path: ../
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `block_2/b19_plugin_example/example/lib/main.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:my_plugin/my_plugin.dart';
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Пример плагина',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('Пример плагина')), body: Center(child: Text(MyPlugin.hello(), style: const TextStyle(fontSize: 24)))),
);
}
}
```

Файл `block_2/b19_plugin_example/lib/my_plugin.dart`:

```dart
class MyPlugin {
const MyPlugin._();
static String hello() => 'Привет из плагина';
}
```

Файл `block_2/b19_plugin_example/pubspec.yaml`:

```yaml
name: my_plugin
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

### Блок 2. Задание 20. Конфликт транзитивного Git-пакета: разные ветки одного репозитория

Файл `block_2/b20_git_branch_conflict/pubspec.yaml`:

```yaml
name: git_conflict_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  module_auth:
    path: packages/module_auth
  module_ui:
    path: packages/module_ui
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
dependency_overrides:
  kit:
    git:
      url: https://github.com/company/kit.git
      ref: v1.4.0
flutter:
  uses-material-design: true
```

Файл `block_2/b20_git_branch_conflict/git_ref_conflicts.dart`:

```dart
class GitDep {
const GitDep(this.module, this.url, this.ref);
final String module;
final String url;
final String ref;
}
void main() {
const deps = [GitDep('module_auth', 'https://github.com/company/kit.git', 'feature/a'), GitDep('module_ui', 'https://github.com/company/kit.git', 'feature/b')];
final refs = <String, Set<String>>{};
for (final dep in deps) {
refs.putIfAbsent(dep.url, () => <String>{}).add(dep.ref);
}
refs.forEach((url, set) {
if (set.length > 1) {
print('Конфликт: $url запрашивается в ветках ${set.join(' и ')}');
print('Решение: единый тег или коммит через dependency_overrides:');
print('dependency_overrides:\n  kit:\n    git:\n      url: $url\n      ref: v1.4.0');
}
});
}
```


## Блок 3 (задания 21–30). Кодогенерация, build_runner и метапрограммирование

### Блок 3. Задание 21. Генерация неизменяемых сущностей Freezed

Файл `block_3/b21_freezed_user/pubspec.yaml`:

```yaml
name: freezed_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  freezed_annotation: ^2.4.1
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  build_runner: ^2.4.8
  freezed: ^2.4.7
flutter:
  uses-material-design: true
```

Файл `block_3/b21_freezed_user/user.dart`:

```dart
import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
@freezed
class User with _$User {
const factory User({required int id, required String name}) = _User;
}
void main() {
const user = User(id: 1, name: 'Анна');
final admin = user.copyWith(name: 'Администратор');
final label = switch (admin) {
User(:final name) => 'Имя: $name',
};
print(label);
print(user == const User(id: 1, name: 'Анна'));
}
```

### Блок 3. Задание 22. Автоматический генератор роутинга auto_route

Файл `block_3/b22_auto_route/pubspec.yaml`:

```yaml
name: auto_route_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  auto_route: ^8.0.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  auto_route_generator: ^8.0.0
  build_runner: ^2.4.8
flutter:
  uses-material-design: true
```

Файл `block_3/b22_auto_route/app_router.dart`:

```dart
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
part 'app_router.gr.dart';
@RoutePage()
class HomePage extends StatelessWidget {
const HomePage({super.key});
@override
Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Главная')), body: const Center(child: Text('auto_route')));
}
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
@override
List<AutoRoute> get routes => [AutoRoute(page: HomeRoute.page, initial: true)];
}
void main() => runApp(MaterialApp.router(routerConfig: AppRouter().config()));
```

### Блок 3. Задание 23. Генератор ассетов FlutterGen

Файл `block_3/b23_flutter_gen/pubspec.yaml`:

```yaml
name: gen_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  build_runner: ^2.4.8
  flutter_gen_runner: ^5.4.0
flutter_gen:
  output: lib/gen/
  integrations:
    flutter_svg: false
flutter:
  uses-material-design: true
  assets:
    - assets/images/
```

Файл `block_3/b23_flutter_gen/main.dart`:

```dart
import 'gen/assets.gen.dart';
import 'package:flutter/material.dart';
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'FlutterGen',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('FlutterGen')), body: Center(child: Assets.images.logo.image(width: 120))),
);
}
}
```

### Блок 3. Задание 24. Оптимизация скорости build_runner: generate_for

Файл `block_3/b24_generate_for/build.yaml`:

```yaml
targets:
  $default:
    builders:
      json_serializable:
        generate_for:
          include:
            - lib/models/**
      freezed:
        generate_for:
          include:
            - lib/models/**
```

### Блок 3. Задание 25. Генерация REST-клиента через Retrofit

Файл `block_3/b25_retrofit/pubspec.yaml`:

```yaml
name: retrofit_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  dio: ^5.4.1
  retrofit: ^4.1.0
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  retrofit_generator: ^8.1.0
  build_runner: ^2.4.8
flutter:
  uses-material-design: true
```

Файл `block_3/b25_retrofit/api.dart`:

```dart
import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
part 'api.g.dart';
class Product {
const Product({required this.id, required this.title});
final int id;
final String title;
factory Product.fromJson(Map<String, dynamic> json) => Product(id: json['id'] as int, title: json['title'] as String);
}
@RestApi(baseUrl: 'https://api.store.ru')
abstract class Api {
factory Api(Dio dio, {String? baseUrl}) = _Api;
@GET('/products')
Future<List<Product>> getProducts();
@GET('/products/{id}')
Future<Product> getProduct(@Path('id') int id);
}
Future<void> main() async {
final api = Api(Dio());
print((await api.getProducts()).length);
}
```

### Блок 3. Задание 26. Внедрение зависимостей через Injectable

Файл `block_3/b26_injectable/pubspec.yaml`:

```yaml
name: injectable_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  get_it: ^7.6.7
  injectable: ^2.3.2
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  injectable_generator: ^2.4.1
  build_runner: ^2.4.8
flutter:
  uses-material-design: true
```

Файл `block_3/b26_injectable/injection.dart`:

```dart
import 'injection.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
final GetIt getIt = GetIt.instance;
@InjectableInit()
void configureDependencies() => getIt.init();
@lazySingleton
class ProductRepository {
List<String> products() => const ['Наушники', 'Мышь'];
}
@injectable
class ProductService {
ProductService(this.repository);
final ProductRepository repository;
}
void main() {
configureDependencies();
print(getIt<ProductService>().repository.products());
}
```

### Блок 3. Задание 27. Генерация базы данных Drift

Файл `block_3/b27_drift/pubspec.yaml`:

```yaml
name: drift_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  drift: ^2.15.0
  sqlite3_flutter_libs: ^0.5.20
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  drift_dev: ^2.15.0
  build_runner: ^2.4.8
flutter:
  uses-material-design: true
```

Файл `block_3/b27_drift/database.dart`:

```dart
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
part 'database.g.dart';
class Products extends Table {
IntColumn get id => integer().autoIncrement()();
TextColumn get title => text()();
RealColumn get price => real()();
}
@DriftDatabase(tables: [Products])
class AppDatabase extends _$AppDatabase {
AppDatabase() : super(NativeDatabase.memory());
@override
int get schemaVersion => 1;
}
Future<void> main() async {
final db = AppDatabase();
await db.into(db.products).insert(ProductsCompanion.insert(title: 'Наушники', price: 4990));
print(await db.select(db.products).get());
await db.close();
}
```

### Блок 3. Задание 28. Замер скорости build_runner

Файл `block_3/b28_build_runner_timing/measure_build_runner.dart`:

```dart
import 'dart:io';
Future<int> timed(List<String> args) async {
await Process.run('dart', ['run', 'build_runner', 'clean'], runInShell: true);
final watch = Stopwatch()..start();
final result = await Process.run('dart', ['run', 'build_runner', 'build', '--delete-conflicting-outputs', ...args], runInShell: true);
watch.stop();
print('build_runner ${args.join(' ')} (код ${result.exitCode}): ${watch.elapsedMilliseconds} мс');
return watch.elapsedMilliseconds;
}
Future<void> main() async {
final normal = await timed([]);
final lowResources = await timed(['--low-resources-mode']);
await timed(['--track-performance']);
print('Обычный режим: $normal мс, режим экономии ресурсов: $lowResources мс');
print('Флага --performance у build_runner нет: время шагов сохраняет --track-performance (отчёт .dart_tool/build/performance.html).');
print('Ускорение даёт фильтр generate_for в build.yaml и инкрементальная пересборка, а не отдельный флаг.');
}
```

### Блок 3. Задание 29. Разрешение конфликта файла *.g.dart при слиянии веток

Файл `block_3/b29_merge_generated_conflict/resolve_generated_conflict.sh`:

```bash
#!/usr/bin/env bash
set -e
for file in $(git diff --name-only --diff-filter=U | grep -E '\.(g|freezed|gr)\.dart$'); do
git rm -f --cached "$file" 2>/dev/null || true
rm -f "$file"
echo "Удалён конфликтный файл $file"
done
dart run build_runner build --delete-conflicting-outputs
git add -A
echo "Файлы сгенерированы заново, конфликт устранён"
```

### Блок 3. Задание 30. CI-проверка актуальности кодогенерации

Файл `block_3/b30_ci_generated_check/check_generated.yml`:

```yaml
name: check-generated
on:
  pull_request:
    branches: [main]
jobs:
  generated:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: stable
          cache: true
      - run: flutter pub get
      - run: dart run build_runner build --delete-conflicting-outputs
      - name: Проверка, что сгенерированный код закоммичен
        run: git diff --exit-code
```


## Блок 4 (задания 31–40). Нативные плагины, CocoaPods и Gradle-конфликты

### Блок 4. Задание 31. Ошибка checkDebugAarMetadata: версия compileSdk

Файл `block_4/b31_check_aar_metadata/android/app/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = 34
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
```

### Блок 4. Задание 32. Конфликт дубликатов Dex-файлов: multiDexEnabled

Файл `block_4/b32_multidex/android/app/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
multiDexEnabled = true
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
dependencies {
implementation("androidx.multidex:multidex:2.0.1")
}
```

### Блок 4. Задание 33. Сброс кэша CocoaPods на Apple Silicon

Файл `block_4/b33_pods_apple_silicon/reset_pods.sh`:

```bash
#!/usr/bin/env bash
set -e
flutter clean
flutter pub get
cd ios
rm -rf Pods Podfile.lock .symlinks
pod cache clean --all
arch -x86_64 pod install --repo-update
cd ..
echo "Pods пересозданы"
```

### Блок 4. Задание 34. Интеграция Google Maps: ключи API для Android и iOS

Файл `block_4/b34_google_maps_keys/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
<uses-permission android:name="android.permission.INTERNET"/>
<application
android:label="my_app"
android:name="${applicationName}"
android:icon="@mipmap/ic_launcher">
<activity
android:name=".MainActivity"
android:exported="true"
android:launchMode="singleTop"
android:theme="@style/LaunchTheme"
android:configChanges="orientation|keyboardHidden|keyboard|screenSize|smallestScreenSize|locale|layoutDirection|fontScale|screenLayout|density|uiMode"
android:hardwareAccelerated="true"
android:windowSoftInputMode="adjustResize">
<meta-data android:name="io.flutter.embedding.android.NormalTheme" android:resource="@style/NormalTheme"/>
<intent-filter>
<action android:name="android.intent.action.MAIN"/>
<category android:name="android.intent.category.LAUNCHER"/>
</intent-filter>
</activity>
<meta-data android:name="com.google.android.geo.API_KEY" android:value="YOUR_API_KEY"/>
<meta-data android:name="flutterEmbedding" android:value="2"/>
</application>
</manifest>
```

Файл `block_4/b34_google_maps_keys/AppDelegate.swift`:

```swift
import Flutter
import UIKit
import GoogleMaps
@main
@objc class AppDelegate: FlutterAppDelegate {
override func application(_ application: UIApplication, didFinishLaunchingWithOptions launchOptions: [UIApplication.LaunchOptionsKey: Any]?) -> Bool {
GMSServices.provideAPIKey("YOUR_API_KEY")
GeneratedPluginRegistrant.register(with: self)
return super.application(application, didFinishLaunchingWithOptions: launchOptions)
}
}
```

### Блок 4. Задание 35. Смена версии Kotlin в android/build.gradle

Файл `block_4/b35_kotlin_version/android/build.gradle`:

```groovy
buildscript {
ext.kotlin_version = '1.9.24'
repositories {
google()
mavenCentral()
}
dependencies {
classpath 'com.android.tools.build:gradle:8.1.0'
classpath "org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlin_version"
}
}
allprojects {
repositories {
google()
mavenCentral()
}
}
rootProject.buildDir = '../build'
subprojects {
project.buildDir = "${rootProject.buildDir}/${project.name}"
}
subprojects {
project.evaluationDependsOn(':app')
}
tasks.register("clean", Delete) {
delete rootProject.buildDir
}
```

### Блок 4. Задание 36. Статические фреймворки в Podfile

Файл `block_4/b36_podfile_static/ios/Podfile`:

```ruby
platform :ios, '13.0'
ENV['COCOAPODS_DISABLE_STATS'] = 'true'
project 'Runner', {
'Debug' => :debug,
'Profile' => :release,
'Release' => :release,
}
def flutter_root
generated_xcode_build_settings_path = File.expand_path(File.join('..', 'Flutter', 'Generated.xcconfig'), __FILE__)
unless File.exist?(generated_xcode_build_settings_path)
raise "#{generated_xcode_build_settings_path} must exist. If you're running pod install manually, make sure flutter pub get is executed first"
end
File.foreach(generated_xcode_build_settings_path) do |line|
matches = line.match(/FLUTTER_ROOT\=(.*)/)
return matches[1].strip if matches
end
raise "FLUTTER_ROOT not found in #{generated_xcode_build_settings_path}. Try deleting Generated.xcconfig, then run flutter pub get"
end
require File.expand_path(File.join('packages', 'flutter_tools', 'bin', 'podhelper'), flutter_root)
flutter_ios_podfile_setup
target 'Runner' do
use_frameworks! :linkage => :static
use_modular_headers!
flutter_install_all_ios_pods File.dirname(File.realpath(__FILE__))
target 'RunnerTests' do
inherit! :search_paths
end
end
post_install do |installer|
installer.pods_project.targets.each do |target|
flutter_additional_ios_build_settings(target)
end
end
```

### Блок 4. Задание 37. Фоновые разрешения геолокации: UIBackgroundModes

Файл `block_4/b37_background_location/ios/Runner/Info.plist`:

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
<key>CFBundleDevelopmentRegion</key>
<string>$(DEVELOPMENT_LANGUAGE)</string>
<key>CFBundleDisplayName</key>
<string>My App</string>
<key>CFBundleExecutable</key>
<string>$(EXECUTABLE_NAME)</string>
<key>CFBundleIdentifier</key>
<string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
<key>CFBundleInfoDictionaryVersion</key>
<string>6.0</string>
<key>CFBundleName</key>
<string>my_app</string>
<key>CFBundlePackageType</key>
<string>APPL</string>
<key>CFBundleShortVersionString</key>
<string>$(FLUTTER_BUILD_NAME)</string>
<key>CFBundleSignature</key>
<string>????</string>
<key>CFBundleVersion</key>
<string>$(FLUTTER_BUILD_NUMBER)</string>
<key>LSRequiresIPhoneOS</key>
<true/>
<key>UILaunchStoryboardName</key>
<string>LaunchScreen</string>
<key>UIMainStoryboardFile</key>
<string>Main</string>
<key>UIBackgroundModes</key>
<array>
<string>location</string>
</array>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Геопозиция нужна для поиска ближайших магазинов</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>Геопозиция нужна для работы приложения в фоновом режиме</string>
<key>UISupportedInterfaceOrientations</key>
<array>
<string>UIInterfaceOrientationPortrait</string>
<string>UIInterfaceOrientationLandscapeLeft</string>
<string>UIInterfaceOrientationLandscapeRight</string>
</array>
<key>UIViewControllerBasedStatusBarAppearance</key>
<false/>
<key>CADisableMinimumFrameDurationOnPhone</key>
<true/>
<key>UIApplicationSupportsIndirectInputEvents</key>
<true/>
</dict>
</plist>
```

### Блок 4. Задание 38. Условный вызов плагина по платформе

Файл `block_4/b38_platform_guard/platform_guard.dart`:

```dart
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
bool get supportsBiometrics => !kIsWeb && (Platform.isAndroid || Platform.isIOS);
Future<String> authenticate() async {
if (!supportsBiometrics) return 'Биометрия не поддерживается на этой платформе';
return 'Здесь вызывается метод плагина local_auth';
}
void main() => runApp(MaterialApp(home: Scaffold(body: Center(child: FutureBuilder<String>(future: authenticate(), builder: (context, snapshot) => Text(snapshot.data ?? 'Проверка платформы'))))));
```

### Блок 4. Задание 39. Push-уведомления Firebase

Файл `block_4/b39_firebase_push/pubspec.yaml`:

```yaml
name: push_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  firebase_core: ^2.27.0
  firebase_messaging: ^14.7.19
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
```

Файл `block_4/b39_firebase_push/main.dart`:

```dart
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
Future<void> main() async {
WidgetsFlutterBinding.ensureInitialized();
await Firebase.initializeApp();
final messaging = FirebaseMessaging.instance;
await messaging.requestPermission();
final token = await messaging.getToken();
runApp(MaterialApp(home: Scaffold(body: Center(child: SelectableText('FCM token: $token')))));
}
```

Файл `block_4/b39_firebase_push/android/app/build.gradle.kts`:

```kotlin
plugins {
id("com.android.application")
id("kotlin-android")
id("dev.flutter.flutter-gradle-plugin")
id("com.google.gms.google-services")
}
android {
namespace = "ru.university.myapp"
compileSdk = flutter.compileSdkVersion
ndkVersion = flutter.ndkVersion
compileOptions {
sourceCompatibility = JavaVersion.VERSION_11
targetCompatibility = JavaVersion.VERSION_11
}
kotlinOptions {
jvmTarget = JavaVersion.VERSION_11.toString()
}
defaultConfig {
applicationId = "ru.university.myapp"
minSdk = flutter.minSdkVersion
targetSdk = flutter.targetSdkVersion
versionCode = flutter.versionCode
versionName = flutter.versionName
}
buildTypes {
release {
signingConfig = signingConfigs.getByName("debug")
}
}
}
flutter {
source = "../.."
}
```

> Примечание: Файл android/app/google-services.json и ios/Runner/GoogleService-Info.plist скачиваются из консоли Firebase (или создаются командой flutterfire configure) и в архив не входят.

### Блок 4. Задание 40. Переход на декларативный Plugins DSL в settings.gradle

Файл `block_4/b40_plugins_dsl/android/settings.gradle`:

```groovy
pluginManagement {
def flutterSdkPath = {
def properties = new Properties()
file("local.properties").withInputStream { properties.load(it) }
def flutterSdkPath = properties.getProperty("flutter.sdk")
assert flutterSdkPath != null, "flutter.sdk not set in local.properties"
return flutterSdkPath
}()
includeBuild("$flutterSdkPath/packages/flutter_tools/gradle")
repositories {
google()
mavenCentral()
gradlePluginPortal()
}
}
plugins {
id "dev.flutter.flutter-plugin-loader" version "1.0.0"
id "com.android.application" version "8.1.0" apply false
id "org.jetbrains.kotlin.android" version "1.9.24" apply false
}
include ":app"
```


## Блок 5 (задания 41–50). Безопасность, лицензирование, аудит и CI/CD

### Блок 5. Задание 41. Экран лицензий и регистрация лицензии шрифта в LicenseRegistry

Файл `block_5/b41_license_page/pubspec.yaml`:

```yaml
name: license_demo
description: "Учебный проект"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
flutter:
  uses-material-design: true
  assets:
    - assets/licenses/
```

Файл `block_5/b41_license_page/licenses.dart`:

```dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
void registerFontLicense() {
LicenseRegistry.addLicense(() async* {
final text = await rootBundle.loadString('assets/licenses/montserrat_ofl.txt');
yield LicenseEntryWithLineBreaks(<String>['Montserrat'], text);
});
}
void main() {
registerFontLicense();
runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: LicenseHome()));
}
class LicenseHome extends StatelessWidget {
const LicenseHome({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('О приложении')),
body: Center(child: FilledButton(onPressed: () => showLicensePage(context: context, applicationName: 'Store', applicationVersion: '1.0.0'), child: const Text('Лицензии'))),
);
}
}
```

### Блок 5. Задание 42. Аудит открытых лицензий: извлечение текстов в JSON

Файл `block_5/b42_oss_licenses_json/export_licenses.dart`:

```dart
import 'dart:convert';
import 'dart:io';
Map<String, String> readLicenses() {
final config = jsonDecode(File('.dart_tool/package_config.json').readAsStringSync()) as Map<String, dynamic>;
final base = Directory('.dart_tool').absolute.uri;
final result = <String, String>{};
for (final item in (config['packages'] as List<dynamic>).cast<Map<String, dynamic>>()) {
final dir = Directory.fromUri(base.resolve(item['rootUri'] as String));
for (final name in ['LICENSE', 'LICENSE.md', 'LICENSE.txt', 'license', 'COPYING']) {
final file = File('${dir.path}/$name');
if (file.existsSync()) {
result[item['name'] as String] = file.readAsStringSync();
break;
}
}
}
return result;
}
void main() {
final licenses = readLicenses();
final items = [for (final entry in licenses.entries) {'name': entry.key, 'license': entry.value}];
Directory('assets').createSync(recursive: true);
File('assets/oss_licenses.json').writeAsStringSync(const JsonEncoder.withIndent('  ').convert(items));
print('Лицензий извлечено: ${items.length}, файл assets/oss_licenses.json');
}
```

> Примечание: Скрипт читает .dart_tool/package_config.json и берёт файл LICENSE каждого пакета, то есть делает то же, что утилита flutter_oss_licenses, но без дополнительных зависимостей. Перед запуском выполните flutter pub get.

### Блок 5. Задание 43. Блокировка копилефтных лицензий GPL/AGPL

Файл `block_5/b43_copyleft_check/copyleft_check.dart`:

```dart
import 'dart:convert';
import 'dart:io';
Map<String, String> readLicenses() {
final config = jsonDecode(File('.dart_tool/package_config.json').readAsStringSync()) as Map<String, dynamic>;
final base = Directory('.dart_tool').absolute.uri;
final result = <String, String>{};
for (final item in (config['packages'] as List<dynamic>).cast<Map<String, dynamic>>()) {
final dir = Directory.fromUri(base.resolve(item['rootUri'] as String));
for (final name in ['LICENSE', 'LICENSE.md', 'LICENSE.txt', 'license', 'COPYING']) {
final file = File('${dir.path}/$name');
if (file.existsSync()) {
result[item['name'] as String] = file.readAsStringSync();
break;
}
}
}
return result;
}
void main() {
final pattern = RegExp(r'GNU (AFFERO )?GENERAL PUBLIC LICENSE', caseSensitive: false);
final licenses = readLicenses();
final bad = licenses.entries.where((entry) => pattern.hasMatch(entry.value)).map((entry) => entry.key).toList();
print('Проверено лицензий: ${licenses.length}');
if (bad.isEmpty) {
print('Библиотек с лицензиями GPL/AGPL не найдено');
return;
}
print('Запрещённые лицензии GPL/AGPL у пакетов: ${bad.join(', ')}');
exit(1);
}
```

### Блок 5. Задание 44. Кэширование pub-cache в GitHub Actions

Файл `block_5/b44_ci_pub_cache/ci_cache.yml`:

```yaml
name: ci
on:
  pull_request:
    branches: [main]
jobs:
  test:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: stable
      - uses: actions/cache@v4
        with:
          path: ~/.pub-cache
          key: pub-${{ runner.os }}-${{ hashFiles('**/pubspec.lock') }}
          restore-keys: pub-${{ runner.os }}-
      - run: flutter pub get
      - run: flutter test
```

> Примечание: Выигрыш во времени зависит от числа пакетов; гарантировать ровно трёхкратное ускорение нельзя.

### Блок 5. Задание 45. Аутентификация в приватном репозитории через PUB_TOKEN

Файл `block_5/b45_ci_pub_token/ci_pub_token.yml`:

```yaml
name: build
on:
  push:
    branches: [main]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: subosito/flutter-action@v2
        with:
          channel: stable
      - name: Авторизация в приватном реестре
        env:
          PUB_TOKEN: ${{ secrets.PUB_TOKEN }}
        run: dart pub token add https://pub.internal-company.ru --env-var PUB_TOKEN
      - run: flutter pub get
      - run: flutter build apk
```

### Блок 5. Задание 46. Защита от подмены пакетов (typosquatting)

Файл `block_5/b46_typosquatting/typosquatting_check.dart`:

```dart
import 'dart:io';
const popular = ['provider', 'dio', 'http', 'bloc', 'flutter_bloc', 'riverpod', 'get_it', 'intl', 'shared_preferences', 'path_provider', 'cached_network_image', 'url_launcher'];
int levenshtein(String a, String b) {
var previous = List<int>.generate(b.length + 1, (i) => i);
for (var i = 1; i <= a.length; i++) {
final current = <int>[i];
for (var j = 1; j <= b.length; j++) {
final cost = a[i - 1] == b[j - 1] ? 0 : 1;
final best = [previous[j] + 1, current[j - 1] + 1, previous[j - 1] + cost].reduce((x, y) => x < y ? x : y);
current.add(best);
}
previous = current;
}
return previous[b.length];
}
List<String> dependencies() {
final file = File('pubspec.yaml');
if (!file.existsSync()) return ['provider', 'providar', 'dioo', 'intl'];
final names = <String>[];
var section = '';
for (final line in file.readAsLinesSync()) {
if (RegExp(r'^[a-z_]+:').hasMatch(line)) {
section = line.split(':').first;
continue;
}
final match = RegExp(r'^  ([a-z0-9_]+):').firstMatch(line);
if (match != null && (section == 'dependencies' || section == 'dev_dependencies')) names.add(match.group(1)!);
}
return names;
}
void main() {
var suspicious = 0;
for (final name in dependencies()) {
if (popular.contains(name)) continue;
for (final brand in popular) {
if (levenshtein(name, brand) <= 2) {
print('Подозрительное имя: $name похоже на $brand');
suspicious++;
}
}
}
print('Подозрительных пакетов: $suspicious');
exit(suspicious == 0 ? 0 : 1);
}
```

### Блок 5. Задание 47. Анализ зависимостей без интернета (offline mode)

Файл `block_5/b47_offline_mode/offline_check.dart`:

```dart
import 'dart:io';
Future<void> main() async {
final lock = File('pubspec.lock');
if (!lock.existsSync()) {
print('Нет pubspec.lock: без него offline-режим не может зафиксировать версии');
return;
}
final home = Platform.environment['HOME'] ?? Platform.environment['USERPROFILE'] ?? '.';
final cache = Platform.environment['PUB_CACHE'] ?? '$home/.pub-cache';
final pattern = RegExp(r'^  ([a-z0-9_]+):\n(?:    .*\n)*?    source: hosted\n    version: "([^"]+)"', multiLine: true);
final missing = <String>[];
for (final match in pattern.allMatches(lock.readAsStringSync())) {
final dir = Directory('$cache/hosted/pub.dev/${match.group(1)}-${match.group(2)}');
if (!dir.existsSync()) missing.add('${match.group(1)} ${match.group(2)}');
}
print(missing.isEmpty ? 'Все hosted-пакеты уже в кэше $cache' : 'Нет в кэше: ${missing.join(', ')}');
final result = await Process.run('flutter', ['pub', 'get', '--offline'], runInShell: true);
print('flutter pub get --offline завершился с кодом ${result.exitCode}');
print('Условия успеха: все нужные версии уже лежат в pub-cache, pubspec.lock соответствует pubspec.yaml, git-пакеты есть в кэше git.');
}
```

### Блок 5. Задание 48. Проверка готовности графа зависимостей к новой версии SDK

Файл `block_5/b48_sdk_readiness/sdk_readiness.dart`:

```dart
import 'dart:convert';
import 'dart:io';
Future<void> main() async {
final result = await Process.run('flutter', ['pub', 'outdated', '--json'], runInShell: true);
if (result.exitCode != 0) {
stderr.write(result.stderr);
exit(result.exitCode);
}
final data = jsonDecode(result.stdout as String) as Map<String, dynamic>;
String? version(Map<String, dynamic> item, String key) => (item[key] as Map<String, dynamic>?)?['version'] as String?;
var blocked = 0;
for (final item in (data['packages'] as List<dynamic>).cast<Map<String, dynamic>>()) {
final latest = version(item, 'latest');
final resolvable = version(item, 'resolvable');
if (latest != null && resolvable != null && latest != resolvable) {
blocked++;
print('${item['package']}: доступна ${resolvable}, но последняя версия $latest блокируется ограничениями');
}
}
print('Пакетов, блокирующих миграцию на новые версии: $blocked');
print('Для старой проверки Null Safety: dart pub outdated --mode=null-safety');
}
```

### Блок 5. Задание 49. Конфигурация Dependabot для еженедельного сканирования

Файл `block_5/b49_dependabot/dependabot.yml`:

```yaml
version: 2
updates:
  - package-ecosystem: "pub"
    directory: "/"
    schedule:
      interval: "weekly"
      day: "monday"
    open-pull-requests-limit: 5
    labels:
      - "dependencies"
```

### Блок 5. Задание 50. Комплексный стресс-тест графа зависимостей

Файл `block_5/b50_dependency_stress_test/stress_test.dart`:

```dart
class Version implements Comparable<Version> {
const Version(this.major, this.minor, this.patch, [this.pre]);
final int major;
final int minor;
final int patch;
final String? pre;
factory Version.parse(String text) {
final trimmed = text.trim();
final dash = trimmed.indexOf('-');
final core = dash == -1 ? trimmed : trimmed.substring(0, dash);
final pre = dash == -1 ? null : trimmed.substring(dash + 1);
final parts = core.split('.');
if (parts.length != 3) {
throw FormatException('Некорректная версия: $text');
}
return Version(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]), pre);
}
@override
int compareTo(Version other) {
if (major != other.major) return major.compareTo(other.major);
if (minor != other.minor) return minor.compareTo(other.minor);
if (patch != other.patch) return patch.compareTo(other.patch);
final a = pre;
final b = other.pre;
if (a == b) return 0;
if (a == null) return 1;
if (b == null) return -1;
return a.compareTo(b);
}
@override
bool operator ==(Object other) => other is Version && compareTo(other) == 0;
@override
int get hashCode => Object.hash(major, minor, patch, pre);
@override
String toString() => '$major.$minor.$patch${pre == null ? '' : '-$pre'}';
}
class VersionRange {
const VersionRange(this.min, this.max, {this.minInclusive = true, this.maxInclusive = false});
final Version? min;
final Version? max;
final bool minInclusive;
final bool maxInclusive;
factory VersionRange.caret(String text) {
final base = Version.parse(text);
final Version upper;
if (base.major > 0) {
upper = Version(base.major + 1, 0, 0);
} else if (base.minor > 0) {
upper = Version(0, base.minor + 1, 0);
} else {
upper = Version(0, 0, base.patch + 1);
}
return VersionRange(base, upper);
}
factory VersionRange.parse(String text) {
final source = text.trim().replaceAll('"', '');
if (source == 'any') return const VersionRange(null, null);
if (source.startsWith('^')) return VersionRange.caret(source.substring(1));
Version? low;
Version? high;
var lowInclusive = true;
var highInclusive = false;
for (final token in source.split(RegExp(r'\s+'))) {
if (token.startsWith('>=')) {
low = Version.parse(token.substring(2));
lowInclusive = true;
} else if (token.startsWith('>')) {
low = Version.parse(token.substring(1));
lowInclusive = false;
} else if (token.startsWith('<=')) {
high = Version.parse(token.substring(2));
highInclusive = true;
} else if (token.startsWith('<')) {
high = Version.parse(token.substring(1));
highInclusive = false;
} else {
final exact = Version.parse(token);
return VersionRange(exact, exact, maxInclusive: true);
}
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
bool allows(Version version) {
final low = min;
if (low != null) {
final result = version.compareTo(low);
if (result < 0 || (result == 0 && !minInclusive)) return false;
}
final high = max;
if (high != null) {
final result = version.compareTo(high);
if (result > 0 || (result == 0 && !maxInclusive)) return false;
}
return true;
}
VersionRange? intersect(VersionRange other) {
var low = min;
var lowInclusive = minInclusive;
final otherLow = other.min;
if (otherLow != null) {
if (low == null || otherLow.compareTo(low) > 0) {
low = otherLow;
lowInclusive = other.minInclusive;
} else if (otherLow == low) {
lowInclusive = lowInclusive && other.minInclusive;
}
}
var high = max;
var highInclusive = maxInclusive;
final otherHigh = other.max;
if (otherHigh != null) {
if (high == null || otherHigh.compareTo(high) < 0) {
high = otherHigh;
highInclusive = other.maxInclusive;
} else if (otherHigh == high) {
highInclusive = highInclusive && other.maxInclusive;
}
}
if (low != null && high != null) {
final result = low.compareTo(high);
if (result > 0 || (result == 0 && !(lowInclusive && highInclusive))) return null;
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
@override
String toString() {
final parts = <String>[];
if (min != null) parts.add('${minInclusive ? '>=' : '>'}$min');
if (max != null) parts.add('${maxInclusive ? '<=' : '<'}$max');
return parts.isEmpty ? 'any' : parts.join(' ');
}
}
Version? pickVersion(VersionRange range, List<Version> available, {bool allowPre = false}) {
final fit = available.where((v) => range.allows(v) && (allowPre || v.pre == null)).toList()..sort();
return fit.isEmpty ? null : fit.last;
}
class Requirement {
const Requirement(this.package, this.requiredBy, this.range);
final String package;
final String requiredBy;
final VersionRange range;
}
Map<String, Version?> resolve(Map<String, List<Version>> catalog, List<Requirement> requirements, Map<String, Version> overrides) {
final merged = <String, VersionRange?>{};
for (final requirement in requirements) {
if (!merged.containsKey(requirement.package)) {
merged[requirement.package] = requirement.range;
continue;
}
final next = merged[requirement.package]?.intersect(requirement.range);
if (next == null && !overrides.containsKey(requirement.package)) print('Конфликт ${requirement.package}: ${requirement.requiredBy}');
merged[requirement.package] = next;
}
return {for (final entry in merged.entries) entry.key: overrides[entry.key] ?? (entry.value == null ? null : pickVersion(entry.value!, catalog[entry.key] ?? <Version>[]))};
}
List<Version> versions(List<String> items) => items.map(Version.parse).toList();
void main() {
final catalog = {'core_utils': versions(['0.0.1']), 'kit': versions(['1.4.0', '1.4.2']), 'dio': versions(['5.4.1', '5.9.9', '6.0.0']), 'intl': versions(['0.18.1', '0.19.0']), 'uuid': versions(['4.2.4', '4.3.0'])};
final requirements = [
Requirement('core_utils', 'app (локальный модуль)', VersionRange.parse('^0.0.1')),
Requirement('kit', 'app (Git-пакет)', VersionRange.parse('^1.4.0')),
Requirement('dio', 'app (публичный пакет)', VersionRange.parse('^5.4.1')),
Requirement('uuid', 'app (публичный пакет)', VersionRange.parse('^4.2.0')),
Requirement('intl', 'app (плагин локализации)', VersionRange.parse('^0.19.0')),
Requirement('intl', 'kit', VersionRange.parse('^0.18.0')),
];
print('Без переопределений:');
resolve(catalog, requirements, {}).forEach((name, version) => print('  $name -> ${version ?? 'КОНФЛИКТ'}'));
print('С dependency_overrides (intl: 0.19.0):');
resolve(catalog, requirements, {'intl': Version.parse('0.19.0')}).forEach((name, version) => print('  $name -> $version'));
print('Проверка: flutter pub get, dart run build_runner build --delete-conflicting-outputs, flutter analyze, flutter build apk --debug');
}
```

Файл `block_5/b50_dependency_stress_test/pubspec.yaml`:

```yaml
name: stress_test_app
description: "Комплексный стресс-тест зависимостей"
publish_to: "none"
version: 1.0.0+1
environment:
  sdk: ">=3.3.0 <4.0.0"
dependencies:
  flutter:
    sdk: flutter
  core_utils:
    path: packages/core_utils
  kit:
    git:
      url: https://github.com/company/kit.git
      ref: v1.4.0
  dio: ^5.4.1
  intl: ^0.19.0
  uuid: ^4.2.0
  json_annotation: ^4.8.1
dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^3.0.0
  build_runner: ^2.4.8
  json_serializable: ^6.7.1
dependency_overrides:
  intl: 0.19.0
flutter:
  uses-material-design: true
```

Файл `block_5/b50_dependency_stress_test/lib/models/item.dart`:

```dart
import 'package:json_annotation/json_annotation.dart';
part 'item.g.dart';
@JsonSerializable()
class Item {
const Item({required this.id, required this.title});
final String id;
final String title;
factory Item.fromJson(Map<String, dynamic> json) => _$ItemFromJson(json);
Map<String, dynamic> toJson() => _$ItemToJson(this);
}
```

Файл `block_5/b50_dependency_stress_test/verify_stress_test.sh`:

```bash
#!/usr/bin/env bash
set -e
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter analyze --fatal-warnings
flutter build apk --debug
```
