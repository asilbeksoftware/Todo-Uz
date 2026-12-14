import 'package:flutter_lesson_18/colors/appcolor.dart';
import 'package:material_ui/material_ui.dart';

class Apptheme {
  static final ThemeData dark = ThemeData(
    colorScheme: ColorScheme.dark(primary: Appcolor.primary),
  );
  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.light(primary: Appcolor.primary),
  );
}
