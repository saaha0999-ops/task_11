import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
bool get supportsBiometrics => !kIsWeb && (Platform.isAndroid || Platform.isIOS);
Future<String> authenticate() async {
if (!supportsBiometrics) return 'Биометрия не поддерживается на этой платформе';
return 'Здесь вызывается метод плагина local_auth';
}
void main() => runApp(MaterialApp(home: Scaffold(body: Center(child: FutureBuilder<String>(future: authenticate(), builder: (context, snapshot) => Text(snapshot.data ?? 'Проверка платформы'))))));
