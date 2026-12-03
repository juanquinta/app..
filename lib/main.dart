import 'package:flutter/material.dart';
import 'app_theme.dart';
import 'routes/app_routes.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(valueListenable: temaActual, builder: (context, modo, _) => MaterialApp(
      debugShowCheckedModeBanner: false, initialRoute: AppRoutes.home, routes: AppRoutes.routes,
      theme: temaClaro, darkTheme: temaOscuro, themeMode: modo,
    ));
  }
}
