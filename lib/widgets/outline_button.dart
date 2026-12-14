import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter_lesson_18/colors/appcolor.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OutlineButton extends StatelessWidget {
  const new({super.key, required this.text, required this.onPressed});
  final String text;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Appcolor.primary, width: 1.5),
        fixedSize: Size(MediaQuery.sizeOf(context).width * 1, 60),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(20),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.fredoka(
          color: AdaptiveTheme.of(context).brightness == Brightness.dark
              ? Appcolor.white
              : Appcolor.black,
          fontWeight: FontWeight.w600,
          fontSize: 20,
        ),
      ),
    );
  }
}
