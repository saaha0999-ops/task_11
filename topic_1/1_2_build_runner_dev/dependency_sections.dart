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
