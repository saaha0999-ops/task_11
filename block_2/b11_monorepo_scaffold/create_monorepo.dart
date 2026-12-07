import 'dart:io';
String pubspecFor(String name, List<String> pathDeps, {bool flutter = false}) {
final buffer = StringBuffer('name: $name\ndescription: Модуль $name\nversion: 0.0.1\npublish_to: none\nenvironment:\n  sdk: ">=3.3.0 <4.0.0"\ndependencies:\n');
if (flutter) buffer.write('  flutter:\n    sdk: flutter\n');
for (final dep in pathDeps) {
buffer.write('  $dep:\n    path: ../packages/$dep\n');
}
return buffer.toString();
}
void main(List<String> args) {
final root = args.isEmpty ? 'monorepo' : args.first;
const packages = <String, List<String>>{'core_utils': [], 'api_client': ['core_utils'], 'ui_kit': ['core_utils']};
packages.forEach((name, deps) {
final dir = Directory('$root/packages/$name/lib')..createSync(recursive: true);
File('$root/packages/$name/pubspec.yaml').writeAsStringSync(pubspecFor(name, deps));
File('${dir.path}/$name.dart').writeAsStringSync('String describe() => \'$name\';\n');
});
Directory('$root/app/lib').createSync(recursive: true);
File('$root/app/pubspec.yaml').writeAsStringSync(pubspecFor('app', packages.keys.toList(), flutter: true));
File('$root/app/lib/main.dart').writeAsStringSync('void main() {}\n');
final tree = Directory(root).listSync(recursive: true).map((entity) => entity.path).toList()..sort();
tree.forEach(print);
}
