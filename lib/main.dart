import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter_lesson_18/screens/home_screen.dart';
import 'package:flutter_lesson_18/screens/login_screen.dart';
import 'package:flutter_lesson_18/themes/apptheme.dart';
import 'package:get_storage/get_storage.dart';
import 'package:material_ui/material_ui.dart';
import 'package:toastification/toastification.dart';

void main(List<String> args) async {
  await GetStorage.init();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    String text = GetStorage().read("login") ?? "null";
    return AdaptiveTheme(
      dark: Apptheme.dark,
      light: Apptheme.light,
      initial: AdaptiveThemeMode.dark,
      builder: (light, dark) => ToastificationWrapper(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          darkTheme: dark,
          theme: light,
          title: "Todo Uz",
          home: text == "login" ? HomeScreen() : LoginScreen(),
        ),
      ),
    );
  }
}
