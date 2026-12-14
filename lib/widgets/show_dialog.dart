import 'package:flutter/widgets.dart';
import 'package:flutter_lesson_18/colors/appcolor.dart';
import 'package:flutter_lesson_18/widgets/appbutton.dart';
import 'package:flutter_lesson_18/widgets/outline_button.dart';
import 'package:google_fonts/google_fonts.dart';

class ShowDialog extends StatelessWidget {
  const new({
    super.key,
    required this.onPressedCancel,
    required this.onPressedExit,
  });
  final void Function()? onPressedExit;
  final void Function()? onPressedCancel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 250,
      decoration: BoxDecoration(),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 3,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(360),
                color: Appcolor.white,
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Ilovadan chiqish",
              style: GoogleFonts.fredoka(
                fontWeight: FontWeight.w700,
                fontSize: 20,
              ),
            ),
            SizedBox(height: 20),
            Text(
              textAlign: TextAlign.center,
              "Ilovadan chindan ham chiqishni xohlaysizmi?\nEslatma: Malumotlaringiz uchib ketishi mumkin!",
              style: GoogleFonts.fredoka(
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: Appcolor.grey,
              ),
            ),
            Spacer(),
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: OutlineButton(
                    text: "Bekor qilish",
                    onPressed: onPressedCancel,
                  ),
                ),
                Expanded(
                  child: Appbutton(text: "Chiqish", onPressed: onPressedExit),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
