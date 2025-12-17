import 'package:flutter/material.dart';
import 'package:zeely_test/src/app/app.dart';
import 'package:zeely_test/src/core/di/injection.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependencies();
  runApp(const App());
}
