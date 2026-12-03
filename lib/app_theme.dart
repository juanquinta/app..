import 'package:flutter/material.dart';

// Control sencillo para alternar el tema desde el menú principal.
final ValueNotifier<ThemeMode> temaActual = ValueNotifier(ThemeMode.light);

ThemeData temaClaro = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF2563EB)),
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xFFF1F5F9),
  inputDecorationTheme: InputDecorationTheme(
    filled: true, fillColor: Colors.white,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  ),
);
ThemeData temaOscuro = ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF60A5FA), brightness: Brightness.dark),
  useMaterial3: true, scaffoldBackgroundColor: const Color(0xFF111827),
);
