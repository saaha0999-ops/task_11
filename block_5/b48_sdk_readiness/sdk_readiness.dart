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
