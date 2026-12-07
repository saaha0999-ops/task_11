import 'dart:convert';
import 'dart:io';
Future<void> main() async {
final file = File('.flutter-plugins-dependencies');
if (file.existsSync()) {
final data = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
final plugins = data['plugins'] as Map<String, dynamic>;
Set<String> names(String platform) => ((plugins[platform] as List<dynamic>?) ?? <dynamic>[]).map((plugin) => (plugin as Map<String, dynamic>)['name'] as String).toSet();
final missing = names('android').difference(names('web'));
print('Плагины без поддержки Web: ${missing.isEmpty ? 'нет' : missing.join(', ')}');
}
final result = await Process.run('flutter', ['build', 'web'], runInShell: true);
print('flutter build web завершился с кодом ${result.exitCode}');
print('Сборка, как правило, проходит, но вызов метода плагина без web-реализации в браузере бросает MissingPluginException.');
print('Решение: проверять kIsWeb перед вызовом плагина.');
}
