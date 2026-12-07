class GitDep {
const GitDep(this.module, this.url, this.ref);
final String module;
final String url;
final String ref;
}
void main() {
const deps = [GitDep('module_auth', 'https://github.com/company/kit.git', 'feature/a'), GitDep('module_ui', 'https://github.com/company/kit.git', 'feature/b')];
final refs = <String, Set<String>>{};
for (final dep in deps) {
refs.putIfAbsent(dep.url, () => <String>{}).add(dep.ref);
}
refs.forEach((url, set) {
if (set.length > 1) {
print('Конфликт: $url запрашивается в ветках ${set.join(' и ')}');
print('Решение: единый тег или коммит через dependency_overrides:');
print('dependency_overrides:\n  kit:\n    git:\n      url: $url\n      ref: v1.4.0');
}
});
}
