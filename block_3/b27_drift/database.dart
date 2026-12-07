import 'package:drift/drift.dart';
import 'package:drift/native.dart';
part 'database.g.dart';
class Products extends Table {
IntColumn get id => integer().autoIncrement()();
TextColumn get title => text()();
RealColumn get price => real()();
}
@DriftDatabase(tables: [Products])
class AppDatabase extends _$AppDatabase {
AppDatabase() : super(NativeDatabase.memory());
@override
int get schemaVersion => 1;
}
Future<void> main() async {
final db = AppDatabase();
await db.into(db.products).insert(ProductsCompanion.insert(title: 'Наушники', price: 4990));
print(await db.select(db.products).get());
await db.close();
}
