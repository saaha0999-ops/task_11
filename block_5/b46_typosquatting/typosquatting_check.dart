import 'dart:io';
const popular = ['provider', 'dio', 'http', 'bloc', 'flutter_bloc', 'riverpod', 'get_it', 'intl', 'shared_preferences', 'path_provider', 'cached_network_image', 'url_launcher'];
int levenshtein(String a, String b) {
var previous = List<int>.generate(b.length + 1, (i) => i);
for (var i = 1; i <= a.length; i++) {
final current = <int>[i];
for (var j = 1; j <= b.length; j++) {
final cost = a[i - 1] == b[j - 1] ? 0 : 1;
final best = [previous[j] + 1, current[j - 1] + 1, previous[j - 1] + cost].reduce((x, y) => x < y ? x : y);
current.add(best);
}
previous = current;
}
return previous[b.length];
}
List<String> dependencies() {
final file = File('pubspec.yaml');
if (!file.existsSync()) return ['provider', 'providar', 'dioo', 'intl'];
final names = <String>[];
var section = '';
for (final line in file.readAsLinesSync()) {
if (RegExp(r'^[a-z_]+:').hasMatch(line)) {
section = line.split(':').first;
continue;
}
final match = RegExp(r'^  ([a-z0-9_]+):').firstMatch(line);
if (match != null && (section == 'dependencies' || section == 'dev_dependencies')) names.add(match.group(1)!);
}
return names;
}
void main() {
var suspicious = 0;
for (final name in dependencies()) {
if (popular.contains(name)) continue;
for (final brand in popular) {
if (levenshtein(name, brand) <= 2) {
print('Подозрительное имя: $name похоже на $brand');
suspicious++;
}
}
}
print('Подозрительных пакетов: $suspicious');
exit(suspicious == 0 ? 0 : 1);
}
