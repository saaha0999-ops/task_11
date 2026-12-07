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
