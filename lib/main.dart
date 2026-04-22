import 'package:apteka/src/core/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:apteka/src/core/router/app_router.dart' as app_router;

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: app_router.AppRouter().config(),
    );
  }
}
