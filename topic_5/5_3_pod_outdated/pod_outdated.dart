import 'dart:io';
Future<void> main() async {
final result = await Process.run('pod', ['outdated'], workingDirectory: 'ios', runInShell: true);
final output = '${result.stdout}${result.stderr}';
print(output);
final lines = output.split('\n').where((line) => line.contains('Flutter') || line.contains('FlutterPluginRegistrant')).toList();
print('Нативные зависимости, связанные с фреймворком Flutter:');
if (lines.isEmpty) {
print('в списке не найдены (выполните flutter pub get и pod install)');
} else {
lines.forEach(print);
}
}
