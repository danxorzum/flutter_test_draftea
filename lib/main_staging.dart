import 'package:flutter/widgets.dart';
import 'package:pokemon_test/app/app.dart';
import 'package:pokemon_test/bootstrap.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await bootstrap(() => const App());
}
