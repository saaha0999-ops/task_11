import 'dart:io';
Future<int> timed(List<String> args) async {
await Process.run('dart', ['run', 'build_runner', 'clean'], runInShell: true);
final watch = Stopwatch()..start();
final result = await Process.run('dart', ['run', 'build_runner', 'build', '--delete-conflicting-outputs', ...args], runInShell: true);
watch.stop();
print('build_runner ${args.join(' ')} (код ${result.exitCode}): ${watch.elapsedMilliseconds} мс');
return watch.elapsedMilliseconds;
}
Future<void> main() async {
final normal = await timed([]);
final lowResources = await timed(['--low-resources-mode']);
await timed(['--track-performance']);
print('Обычный режим: $normal мс, режим экономии ресурсов: $lowResources мс');
print('Флага --performance у build_runner нет: время шагов сохраняет --track-performance (отчёт .dart_tool/build/performance.html).');
print('Ускорение даёт фильтр generate_for в build.yaml и инкрементальная пересборка, а не отдельный флаг.');
}
