import 'dart:io';
Future<void> main() async {
final watch = Stopwatch()..start();
final result = await Process.run('dart', ['run', 'build_runner', 'build', '--track-performance', '--delete-conflicting-outputs'], runInShell: true);
watch.stop();
stdout.write(result.stdout);
stderr.write(result.stderr);
print('Код завершения: ${result.exitCode}, время генерации: ${watch.elapsedMilliseconds} мс');
print('Отчёт о времени шагов: .dart_tool/build/performance.html');
print('Директива part делает user.g.dart частью той же библиотеки, что и user.dart.');
print('Поэтому генератор видит приватные члены, а инкрементальная сборка пересоздаёт *.g.dart только для изменённых исходников.');
}
