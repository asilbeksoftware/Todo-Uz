import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter_lesson_18/colors/appcolor.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class Textfilledediting extends StatelessWidget {
  const new({
    super.key,
    required this.hint,
    required this.eyeBool,
    this.widget,
    required this.controller,
    required this.validator,
  });
  final String hint;
  final bool eyeBool;
  final Widget? widget;
  final TextEditingController controller;
  final String? Function(String? value)? validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: eyeBool,
      textAlign: TextAlign.start,
      style: GoogleFonts.fredoka(
        color: AdaptiveTheme.of(context).brightness == Brightness.dark
            ? Appcolor.white
            : Appcolor.black,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
      decoration: InputDecoration(
        suffixIcon: widget,
        hintText: hint,

        hintStyle: GoogleFonts.fredoka(
          color: Appcolor.grey,
          fontWeight: FontWeight.w500,
          fontSize: 17,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Appcolor.grey, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Appcolor.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Appcolor.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Appcolor.red, width: 1.5),
        ),
      ),
    );
  }
}
