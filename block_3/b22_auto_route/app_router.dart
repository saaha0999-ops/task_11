import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
part 'app_router.gr.dart';
@RoutePage()
class HomePage extends StatelessWidget {
const HomePage({super.key});
@override
Widget build(BuildContext context) => Scaffold(appBar: AppBar(title: const Text('Главная')), body: const Center(child: Text('auto_route')));
}
@AutoRouterConfig()
class AppRouter extends RootStackRouter {
@override
List<AutoRoute> get routes => [AutoRoute(page: HomeRoute.page, initial: true)];
}
void main() => runApp(MaterialApp.router(routerConfig: AppRouter().config()));
