import 'dart:io';
bool supportsNullSafety(String sdkConstraint) {
final match = RegExp(r'>=\s*(\d+)\.(\d+)\.(\d+)').firstMatch(sdkConstraint) ?? RegExp(r'\^\s*(\d+)\.(\d+)\.(\d+)').firstMatch(sdkConstraint);
if (match == null) return false;
final major = int.parse(match.group(1)!);
final minor = int.parse(match.group(2)!);
return major > 2 || (major == 2 && minor >= 12);
}
Future<void> main() async {
for (final sdk in ['>=2.7.0 <3.0.0', '>=2.12.0 <4.0.0', '^3.3.0']) {
print('sdk: "$sdk" => ${supportsNullSafety(sdk) ? 'Sound Null Safety поддерживается' : 'нет поддержки Null Safety'}');
}
print('Проверка зависимостей проекта:');
final result = await Process.run('dart', ['pub', 'outdated', '--mode=null-safety'], runInShell: true);
print(result.stdout);
stderr.write(result.stderr);
}
