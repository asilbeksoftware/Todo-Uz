import 'package:flutter_lesson_18/colors/appcolor.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class CardList extends StatelessWidget {
  const new({
    super.key,
    child,

    required this.title,
    required this.subTitle,
    this.isDone = false,
    required this.onChanged,
    required this.number,
  });

  final String title;
  final String subTitle;
  final String number;
  final bool isDone;
  final void Function(bool? value)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: Appcolor.primary, width: 1),
        borderRadius: BorderRadiusGeometry.circular(20),
      ),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(
            number,
            style: GoogleFonts.fredoka(
              fontWeight: FontWeight.w500,
              fontSize: 22,
              color: Appcolor.white,
            ),
          ),
        ),
        title: Text(
          title,
          style: GoogleFonts.fredoka(
            fontWeight: FontWeight.w600,
            fontSize: 15,
            decorationThickness: 3,
            decoration: isDone == true ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          subTitle,
          style: GoogleFonts.fredoka(
            fontWeight: FontWeight.w600,
            fontSize: 12,
            color: Appcolor.grey,
            decorationThickness: 2,
            decoration: isDone == true ? TextDecoration.lineThrough : null,
          ),
        ),
        trailing: Checkbox(
          value: isDone,
          onChanged: isDone == true ? null : onChanged,
        ),
      ),
    );
  }
}
