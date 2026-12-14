import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_lesson_18/colors/appcolor.dart';
import 'package:flutter_lesson_18/widgets/outline_button.dart';
import 'package:get_storage/get_storage.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class DrawerShow extends StatelessWidget {
  const new({super.key, required this.onPressed});
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Todo Uz",
            style: GoogleFonts.fredoka(
              fontWeight: FontWeight.w700,
              fontSize: 25,
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 30,
                child: Icon(
                  CupertinoIcons.person_fill,
                  size: 40,
                  fontWeight: FontWeight.w700,
                  color: Appcolor.white,
                ),
              ),
              SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Foydalanuvchi:",
                    style: GoogleFonts.fredoka(
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                      color: Appcolor.grey,
                    ),
                  ),
                  Text(
                    GetStorage().read("name") ?? "user_name",
                    style: GoogleFonts.fredoka(
                      fontWeight: FontWeight.w600,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 50),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Ilova haqida:",
                style: GoogleFonts.fredoka(
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                ),
              ),
              Text(
                "🌟 Todo Uz ilovasiga xush kelibsiz!\nEndi muhim ishlaringiz yodingizdan chiqmaydi! 🧠✨\n\n📌 Nimalar qila olasiz?\n🔹 Kunlik vazifalarni oson qo‘shish va boshqarish\n🔹 Bajarilgan ishlarni belgilab borish ✅\n🔹 Vaqtni to‘g‘ri taqsimlash va intizomni oshirish ⏳\n\n🔥 Kichik qadamlar — katta natijalarga olib keladi!",
                style: GoogleFonts.fredoka(
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                  color: Appcolor.grey,
                ),
              ),
            ],
          ),
          Spacer(),
          OutlineButton(text: "Chiqish", onPressed: onPressed),
        ],
      ),
    );
  }
}
