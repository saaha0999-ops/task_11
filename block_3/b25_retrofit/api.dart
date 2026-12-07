import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';
part 'api.g.dart';
class Product {
const Product({required this.id, required this.title});
final int id;
final String title;
factory Product.fromJson(Map<String, dynamic> json) => Product(id: json['id'] as int, title: json['title'] as String);
}
@RestApi(baseUrl: 'https://api.store.ru')
abstract class Api {
factory Api(Dio dio, {String? baseUrl}) = _Api;
@GET('/products')
Future<List<Product>> getProducts();
@GET('/products/{id}')
Future<Product> getProduct(@Path('id') int id);
}
Future<void> main() async {
final api = Api(Dio());
print((await api.getProducts()).length);
}
