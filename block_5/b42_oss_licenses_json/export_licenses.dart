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
