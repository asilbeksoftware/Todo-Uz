import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_lesson_18/colors/appcolor.dart';
import 'package:flutter_lesson_18/screens/home_screen.dart';
import 'package:flutter_lesson_18/widgets/appbutton.dart';
import 'package:flutter_lesson_18/widgets/textfilledediting.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class LoginScreen extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool eyeBool = true;
  bool isDone = false;

  GlobalKey<FormState> globalKey = GlobalKey();
  TextEditingController nameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void funiction() {
    setState(() {
      isDone =
          nameController.text.isNotEmpty && passwordController.text.isNotEmpty;
    });
  }

  @override
  void initState() {
    super.initState();
    nameController.addListener(funiction);
    passwordController.addListener(funiction);
  }

  @override
  void dispose() {
    super.dispose();
    nameController.removeListener(funiction);
    nameController.dispose();
    passwordController.removeListener(funiction);
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          "Todo Uz",
          style: GoogleFonts.fredoka(fontWeight: FontWeight.w700, fontSize: 25),
        ),
      ),
      body: Form(
        key: globalKey,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 30,
              right: 30,
              top: 20,
              bottom: 20,
            ),
            child: Column(
              children: [
                Text(
                  "Ro'yxatdan o'tish",
                  style: GoogleFonts.fredoka(
                    color: Appcolor.white,
                    fontWeight: FontWeight.w500,
                    fontSize: 25,
                  ),
                ),
                Text(
                  textAlign: TextAlign.center,
                  "Ilovaga kirish uchun\nro'yxatdan o'tishingiz shart!",
                  style: GoogleFonts.fredoka(
                    color: Appcolor.grey,
                    fontWeight: FontWeight.w400,
                    fontSize: 17,
                  ),
                ),
                Spacer(),
                Textfilledediting(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Ismingizni kiriting!";
                    } else if (value.isNotEmpty && value.length > 15) {
                      return "Maksimal 15tadan oshmasin!";
                    } else if (value.isNotEmpty && value.length < 3) {
                      return "Kamida 3tadan oshsin!";
                    }
                    return null;
                  },
                  hint: "Ismingizni kiriting",
                  eyeBool: false,
                  controller: nameController,
                ),
                SizedBox(height: 15),
                Textfilledediting(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Parolingizni kiriting!";
                    } else if (value.isNotEmpty && value.length < 8) {
                      return "Kamida 8tadan oshsin!";
                    } else if (value.isNotEmpty && value.length > 15) {
                      return "Maksimal 15tadan oshmasin!";
                    }
                    return null;
                  },
                  controller: passwordController,
                  hint: "Parol yarating",
                  eyeBool: eyeBool,
                  widget: IconButton(
                    onPressed: () {
                      setState(() {
                        if (eyeBool == true) {
                          eyeBool = false;
                        } else {
                          eyeBool = true;
                        }
                      });
                    },
                    icon: eyeBool
                        ? Icon(CupertinoIcons.eye)
                        : Icon(CupertinoIcons.eye_slash),
                  ),
                ),
                Spacer(),
                SizedBox(height: 90),
                Appbutton(
                  text: "Davom etish",
                  onPressed: isDone == true
                      ? () async {
                          if (globalKey.currentState!.validate()) {
                            await GetStorage().write(
                              "name",
                              nameController.text,
                            );
                            await GetStorage().write(
                              "password",
                              passwordController.text,
                            );
                            await GetStorage().write("login", "login");
                            Navigator.pushAndRemoveUntil(
                              // ignore: use_build_context_synchronously
                              context,
                              MaterialPageRoute(
                                builder: (context) => HomeScreen(),
                              ),
                              (_) => false,
                            );
                          } else {}
                        }
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
