import 'package:material_ui/material_ui.dart';

const pine = Color(0xff205746);
const canvasTone = Color(0xfff7f6ef);
const ink = Color(0xff192c25);
const accent = Color(0xffcc694c);

ThemeData atelierTheme() {
  final scheme = ColorScheme.fromSeed(seedColor: pine, surface: canvasTone);
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: scheme.surface,
    textTheme: const TextTheme(
      displaySmall: TextStyle(
        fontWeight: FontWeight.w800,
        letterSpacing: -1.8,
        height: 1.03,
      ),
      headlineSmall: TextStyle(
        fontWeight: FontWeight.w700,
        letterSpacing: -.55,
      ),
      titleLarge: TextStyle(fontWeight: FontWeight.w700),
      bodyMedium: TextStyle(height: 1.4),
    ),
  );
}
