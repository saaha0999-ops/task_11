import 'injection.config.dart';
import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
final GetIt getIt = GetIt.instance;
@InjectableInit()
void configureDependencies() => getIt.init();
@lazySingleton
class ProductRepository {
List<String> products() => const ['Наушники', 'Мышь'];
}
@injectable
class ProductService {
ProductService(this.repository);
final ProductRepository repository;
}
void main() {
configureDependencies();
print(getIt<ProductService>().repository.products());
}
