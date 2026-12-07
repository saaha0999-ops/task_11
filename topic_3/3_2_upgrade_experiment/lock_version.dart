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
