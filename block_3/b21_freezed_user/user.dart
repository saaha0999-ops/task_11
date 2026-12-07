import 'package:freezed_annotation/freezed_annotation.dart';
part 'user.freezed.dart';
@freezed
class User with _$User {
const factory User({required int id, required String name}) = _User;
}
void main() {
const user = User(id: 1, name: 'Анна');
final admin = user.copyWith(name: 'Администратор');
final label = switch (admin) {
User(:final name) => 'Имя: $name',
};
print(label);
print(user == const User(id: 1, name: 'Анна'));
}
