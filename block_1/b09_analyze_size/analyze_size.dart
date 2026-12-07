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
