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
