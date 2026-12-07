import 'dart:io';
class Version implements Comparable<Version> {
const Version(this.major, this.minor, this.patch, [this.pre]);
final int major;
final int minor;
final int patch;
final String? pre;
factory Version.parse(String text) {
final trimmed = text.trim();
final dash = trimmed.indexOf('-');
final core = dash == -1 ? trimmed : trimmed.substring(0, dash);
final pre = dash == -1 ? null : trimmed.substring(dash + 1);
final parts = core.split('.');
if (parts.length != 3) {
throw FormatException('Некорректная версия: $text');
}
return Version(int.parse(parts[0]), int.parse(parts[1]), int.parse(parts[2]), pre);
}
@override
int compareTo(Version other) {
if (major != other.major) return major.compareTo(other.major);
if (minor != other.minor) return minor.compareTo(other.minor);
if (patch != other.patch) return patch.compareTo(other.patch);
final a = pre;
final b = other.pre;
if (a == b) return 0;
if (a == null) return 1;
if (b == null) return -1;
return a.compareTo(b);
}
@override
bool operator ==(Object other) => other is Version && compareTo(other) == 0;
@override
int get hashCode => Object.hash(major, minor, patch, pre);
@override
String toString() => '$major.$minor.$patch${pre == null ? '' : '-$pre'}';
}
class VersionRange {
const VersionRange(this.min, this.max, {this.minInclusive = true, this.maxInclusive = false});
final Version? min;
final Version? max;
final bool minInclusive;
final bool maxInclusive;
factory VersionRange.caret(String text) {
final base = Version.parse(text);
final Version upper;
if (base.major > 0) {
upper = Version(base.major + 1, 0, 0);
} else if (base.minor > 0) {
upper = Version(0, base.minor + 1, 0);
} else {
upper = Version(0, 0, base.patch + 1);
}
return VersionRange(base, upper);
}
factory VersionRange.parse(String text) {
final source = text.trim().replaceAll('"', '');
if (source == 'any') return const VersionRange(null, null);
if (source.startsWith('^')) return VersionRange.caret(source.substring(1));
Version? low;
Version? high;
var lowInclusive = true;
var highInclusive = false;
for (final token in source.split(RegExp(r'\s+'))) {
if (token.startsWith('>=')) {
low = Version.parse(token.substring(2));
lowInclusive = true;
} else if (token.startsWith('>')) {
low = Version.parse(token.substring(1));
lowInclusive = false;
} else if (token.startsWith('<=')) {
high = Version.parse(token.substring(2));
highInclusive = true;
} else if (token.startsWith('<')) {
high = Version.parse(token.substring(1));
highInclusive = false;
} else {
final exact = Version.parse(token);
return VersionRange(exact, exact, maxInclusive: true);
}
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
bool allows(Version version) {
final low = min;
if (low != null) {
final result = version.compareTo(low);
if (result < 0 || (result == 0 && !minInclusive)) return false;
}
final high = max;
if (high != null) {
final result = version.compareTo(high);
if (result > 0 || (result == 0 && !maxInclusive)) return false;
}
return true;
}
VersionRange? intersect(VersionRange other) {
var low = min;
var lowInclusive = minInclusive;
final otherLow = other.min;
if (otherLow != null) {
if (low == null || otherLow.compareTo(low) > 0) {
low = otherLow;
lowInclusive = other.minInclusive;
} else if (otherLow == low) {
lowInclusive = lowInclusive && other.minInclusive;
}
}
var high = max;
var highInclusive = maxInclusive;
final otherHigh = other.max;
if (otherHigh != null) {
if (high == null || otherHigh.compareTo(high) < 0) {
high = otherHigh;
highInclusive = other.maxInclusive;
} else if (otherHigh == high) {
highInclusive = highInclusive && other.maxInclusive;
}
}
if (low != null && high != null) {
final result = low.compareTo(high);
if (result > 0 || (result == 0 && !(lowInclusive && highInclusive))) return null;
}
return VersionRange(low, high, minInclusive: lowInclusive, maxInclusive: highInclusive);
}
@override
String toString() {
final parts = <String>[];
if (min != null) parts.add('${minInclusive ? '>=' : '>'}$min');
if (max != null) parts.add('${maxInclusive ? '<=' : '<'}$max');
return parts.isEmpty ? 'any' : parts.join(' ');
}
}
Version? pickVersion(VersionRange range, List<Version> available, {bool allowPre = false}) {
final fit = available.where((v) => range.allows(v) && (allowPre || v.pre == null)).toList()..sort();
return fit.isEmpty ? null : fit.last;
}
class Advisory {
const Advisory(this.package, this.affected, this.description);
final String package;
final VersionRange affected;
final String description;
}
Map<String, Version> readLock() {
final lock = File('pubspec.lock');
if (!lock.existsSync()) return {'dio': Version.parse('5.4.1'), 'intl': Version.parse('0.19.0')};
final result = <String, Version>{};
final pattern = RegExp(r'^  ([a-z0-9_]+):\n(?:    .*\n)*?    version: "([^"]+)"', multiLine: true);
for (final match in pattern.allMatches(lock.readAsStringSync())) {
try {
result[match.group(1)!] = Version.parse(match.group(2)!);
} on FormatException {
continue;
}
}
return result;
}
void main() {
final advisories = [Advisory('dio', VersionRange.parse('>=5.0.0 <5.4.2'), 'учебная запись об уязвимости; замените данными из базы OSV или pub.dev advisories')];
final installed = readLock();
var found = 0;
for (final advisory in advisories) {
final version = installed[advisory.package];
if (version != null && advisory.affected.allows(version)) {
print('УЯЗВИМО: ${advisory.package} $version: ${advisory.description}');
found++;
}
}
print('Проверено пакетов: ${installed.length}, найдено проблем: $found');
print('Внешние сканеры: osv-scanner --lockfile=pubspec.lock, GitHub Dependabot alerts, dart pub audit (в новых версиях SDK).');
exit(found == 0 ? 0 : 1);
}
