import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutterauthentication/application/app_root.dart';
import 'package:flutterauthentication/application/dependency_injections.dart';
import 'package:flutterauthentication/infrastructure/dependency_injections.dart';

Future main() async {
  registerApplicationDI();
  registerInfraDI();
  await dotenv.load(fileName: ".env");
  runApp(const AppRoot());
}