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
