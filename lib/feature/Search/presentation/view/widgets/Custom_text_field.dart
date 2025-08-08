import 'package:bookapp/costants.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: "Search",
        hintStyle: GoogleFonts.playfairDisplay(
          textStyle: const TextStyle(
            color: kForeign2Color,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        suffixIcon: const Icon(
          Icons.search,
          color: kForeign2Color,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: kForeign3Color,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(
            color: kForeignColor,
          ),
        ),
      ),
    );
  }
}
