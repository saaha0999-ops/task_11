const catalog = [[1, 2, 0], [1, 9, 0], [2, 0, 0], [3, 0, 0]];
List<int>? pickHighest(bool Function(List<int>) allowed) {
List<int>? best;
for (final version in catalog) {
if (!allowed(version)) continue;
if (best == null || version[0] > best[0] || (version[0] == best[0] && version[1] > best[1])) best = version;
}
return best;
}
void main() {
final withAny = pickHighest((version) => true);
final withCaret = pickHighest((version) => version[0] == 1 && version[1] >= 2);
print('Выбор при "any": ${withAny!.join('.')} (мажорная версия изменилась с 1 на ${withAny[0]})');
print('Выбор при "^1.2.0": ${withCaret!.join('.')}');
print('Риски any:');
print('1. Подтягиваются новые мажорные версии с ломающими изменениями.');
print('2. pub upgrade может сломать сборку без единого изменения в коде.');
print('3. Сборки перестают быть воспроизводимыми.');
print('4. Возрастает риск конфликтов с другими пакетами.');
print('5. Вредоносная или ошибочная версия принимается без ограничений.');
}
