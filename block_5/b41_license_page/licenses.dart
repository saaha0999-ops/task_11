import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
void registerFontLicense() {
LicenseRegistry.addLicense(() async* {
final text = await rootBundle.loadString('assets/licenses/montserrat_ofl.txt');
yield LicenseEntryWithLineBreaks(<String>['Montserrat'], text);
});
}
void main() {
registerFontLicense();
runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: LicenseHome()));
}
class LicenseHome extends StatelessWidget {
const LicenseHome({super.key});
@override
Widget build(BuildContext context) {
return Scaffold(
appBar: AppBar(title: const Text('О приложении')),
body: Center(child: FilledButton(onPressed: () => showLicensePage(context: context, applicationName: 'Store', applicationVersion: '1.0.0'), child: const Text('Лицензии'))),
);
}
}
