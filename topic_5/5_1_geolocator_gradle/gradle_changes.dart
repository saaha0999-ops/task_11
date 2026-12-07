import 'dart:convert';
import 'dart:io';
void main() {
final deps = File('.flutter-plugins-dependencies');
if (deps.existsSync()) {
final data = jsonDecode(deps.readAsStringSync()) as Map<String, dynamic>;
final plugins = ((data['plugins'] as Map<String, dynamic>)['android'] as List<dynamic>).cast<Map<String, dynamic>>();
print('Плагины Android, подключённые после pub get: ${plugins.map((plugin) => plugin['name']).join(', ')}');
print('geolocator подключён: ${plugins.any((plugin) => (plugin['name'] as String).startsWith('geolocator'))}');
} else {
print('Файл .flutter-plugins-dependencies не найден, выполните flutter pub get');
}
for (final name in ['android/app/build.gradle', 'android/app/build.gradle.kts']) {
final file = File(name);
if (!file.existsSync()) continue;
print('Строки $name с настройками SDK:');
file.readAsLinesSync().where((line) => line.contains('minSdk') || line.contains('compileSdk')).forEach(print);
}
print('Вывод: сам файл build.gradle после pub get не меняется, плагин подключается автоматически через GeneratedPluginRegistrant и settings.gradle.');
print('Вручную нужно добавить разрешения ACCESS_FINE_LOCATION / ACCESS_COARSE_LOCATION и при необходимости поднять compileSdk.');
}
