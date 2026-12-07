import 'package:flutter/material.dart';
import 'package:my_plugin/my_plugin.dart';
void main() => runApp(const DemoApp());
class DemoApp extends StatelessWidget {
const DemoApp({super.key});
@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
title: 'Пример плагина',
theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple)),
home: Scaffold(appBar: AppBar(title: const Text('Пример плагина')), body: Center(child: Text(MyPlugin.hello(), style: const TextStyle(fontSize: 24)))),
);
}
}
