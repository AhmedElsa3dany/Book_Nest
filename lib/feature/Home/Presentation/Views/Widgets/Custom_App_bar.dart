import 'package:bookapp/costants.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 15),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            'B',
            style: GoogleFonts.protestRevolution(
              textStyle: const TextStyle(
                color: kForeign2Color,
                fontSize: 40,
              ),
            ),
          ),
          Text(
            'ook',
            style: GoogleFonts.notoSerif(
              textStyle: const TextStyle(
                color: kForeignColor,
                fontSize: 30,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            'N',
            style: GoogleFonts.protestRevolution(
              textStyle: const TextStyle(
                color: kForeign2Color,
                fontSize: 40,
              ),
            ),
          ),
          Text(
            'est',
            style: GoogleFonts.notoSerif(
              textStyle: const TextStyle(
                color: kForeignColor,
                fontSize: 30,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
