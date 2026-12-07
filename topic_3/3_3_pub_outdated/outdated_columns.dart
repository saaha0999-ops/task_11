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
