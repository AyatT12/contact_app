import 'package:contact_app/core/utils/app_routes.dart';
import 'package:contact_app/features/screens/main_layout.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'contact app',
      routes: {AppRoutes.mainLayoutRoute: (_) => MainLayout()},
      initialRoute: AppRoutes.mainLayoutRoute,
    );
  }
}
