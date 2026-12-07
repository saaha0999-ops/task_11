import 'dart:io';
const sample = 'app 1.0.0\n|-- dio 5.4.1\n|   |-- async 2.11.0\n|   |   \'-- collection 1.18.0\n|   \'-- http_parser 4.0.2\n\'-- intl 0.19.0';
int treeDepth(String text) {
var depth = 0;
for (final line in text.split('\n')) {
final index = line.indexOf(RegExp(r'[A-Za-z]'));
if (index <= 0) continue;
final level = index ~/ 4;
if (level > depth) depth = level;
}
return depth;
}
Future<void> main() async {
var output = sample;
try {
final compact = await Process.run('flutter', ['pub', 'deps', '--style=compact'], runInShell: true);
if (compact.exitCode == 0) stdout.write(compact.stdout);
final result = await Process.run('flutter', ['pub', 'deps', '--style=tree'], runInShell: true);
if (result.exitCode == 0) output = result.stdout as String;
} catch (_) {
print('flutter недоступен, используется пример дерева');
}
print(output);
print('Глубина самого длинного пути транзитивных зависимостей: ${treeDepth(output)}');
}
