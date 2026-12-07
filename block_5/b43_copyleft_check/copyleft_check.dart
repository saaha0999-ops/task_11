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
