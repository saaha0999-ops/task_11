import 'package:shared_preferences/shared_preferences.dart';
abstract class KeyValueStore {
String? getString(String key);
int? getInt(String key);
Future<void> setString(String key, String value);
Future<void> setInt(String key, int value);
}
class LegacyPrefs {
final Map<String, Object> _box = <String, Object>{};
Object? read(String key) => _box[key];
void write(String key, Object value) => _box[key] = value;
}
class LegacyPrefsAdapter implements KeyValueStore {
LegacyPrefsAdapter(this._legacy);
final LegacyPrefs _legacy;
@override
String? getString(String key) {
final value = _legacy.read(key);
return value is String ? value : null;
}
@override
int? getInt(String key) {
final value = _legacy.read(key);
return value is int ? value : null;
}
@override
Future<void> setString(String key, String value) async => _legacy.write(key, value);
@override
Future<void> setInt(String key, int value) async => _legacy.write(key, value);
}
class SharedPrefsStore implements KeyValueStore {
SharedPrefsStore(this._prefs);
final SharedPreferences _prefs;
@override
String? getString(String key) => _prefs.getString(key);
@override
int? getInt(String key) => _prefs.getInt(key);
@override
Future<void> setString(String key, String value) => _prefs.setString(key, value);
@override
Future<void> setInt(String key, int value) => _prefs.setInt(key, value);
}
Future<void> migrate(KeyValueStore from, KeyValueStore to, List<String> stringKeys, List<String> intKeys) async {
for (final key in stringKeys) {
final value = from.getString(key);
if (value != null) await to.setString(key, value);
}
for (final key in intKeys) {
final value = from.getInt(key);
if (value != null) await to.setInt(key, value);
}
}
Future<void> main() async {
final legacy = LegacyPrefsAdapter(LegacyPrefs());
await legacy.setString('theme', 'dark');
await legacy.setInt('launches', 3);
SharedPreferences.setMockInitialValues(<String, Object>{});
final modern = SharedPrefsStore(await SharedPreferences.getInstance());
await migrate(legacy, modern, ['theme'], ['launches']);
print('theme=${modern.getString('theme')}, launches=${modern.getInt('launches')}');
}
