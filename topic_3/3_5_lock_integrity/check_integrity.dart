import 'dart:io';
void main(List<String> args) {
final package = args.isEmpty ? 'flutter_lints' : args.first;
final lock = File('pubspec.lock');
if (!lock.existsSync()) {
print('Файл pubspec.lock не найден, выполните flutter pub get');
return;
}
final block = RegExp('^  ${RegExp.escape(package)}:\\n(?:    .*\\n)+', multiLine: true).firstMatch(lock.readAsStringSync());
if (block == null) {
print('Пакет $package не найден в pubspec.lock');
return;
}
final hash = RegExp(r'(?:sha256|integrity): "?([0-9a-f]{64})"?').firstMatch(block.group(0)!);
print('Контрольная сумма $package: ${hash?.group(1) ?? 'не найдена'}');
print('В актуальных версиях pub поле называется sha256 (в задании оно названо integrity).');
print('pub сверяет хэш скачанного архива с lock-файлом.');
print('Если архив на сервере подменили, хэш не совпадёт и установка прервётся: это защита от атак на цепочку поставок.');
}
