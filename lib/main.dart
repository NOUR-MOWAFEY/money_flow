import 'package:flutter/material.dart';
import 'package:money_flow/app.dart';
import 'package:money_flow/core/services/app_initializer.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppInitializer.init();
  runApp(const MoneyFlowApp());
}
