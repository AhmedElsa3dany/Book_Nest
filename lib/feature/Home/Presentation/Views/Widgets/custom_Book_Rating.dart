import 'package:bookapp/costants.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomBookLanguage extends StatelessWidget {
  const CustomBookLanguage({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start,
    required this.rating,
  });
  final MainAxisAlignment mainAxisAlignment;
  final String rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        const SizedBox(
          width: 100,
        ),
        const Icon(
          FontAwesomeIcons.globe,
          size: 25,
          color: Color.fromARGB(255, 0, 64, 255),
        ),
        const SizedBox(
          width: 20,
        ),
        Text(
          rating.toUpperCase(),
          maxLines: 2,
          style: GoogleFonts.notoSerif(
            textStyle: const TextStyle(
              color: kForeign2Color,
              fontSize: 20,
              fontWeight: FontWeight.normal,
            ),
          ),
        ),
      ],
    );
  }
}
